`timescale 1ns / 1ps

module cacc_accum_ctrl_slice #(
    parameter int ABUF_DEPTH = 32,
    parameter int DBUF_DEPTH = 16
)(
    input  logic               clk,
    input  logic               rst_n,
    // Control from assembly_ctrl / regfile
    input  logic               mac2accu_pvld,
    input  logic signed [19:0] mac2accu_data,
    input  logic [4:0]         abuf_addr,        // Spatial pixel index (0..31)
    input  logic               channel_first,    // 1 on first channel pass (accumulate with 0)
    input  logic               channel_end,      // 1 on final channel pass (route to delivery)
    input  logic               layer_end,        // 1 on final beat of layer
    input  logic [4:0]         cfg_truncate,     // Right-shift truncation amount
    input  logic               sat_count_clr,
    // Downstream SDP handshake
    input  logic               cacc2sdp_ready,
    output logic               cacc2sdp_valid,
    output logic signed [31:0] cacc2sdp_data,
    output logic               cacc2sdp_layer_end,
    // Upstream CSC credit return & GLB interrupt
    output logic               accu2sc_credit_vld,
    output logic [31:0]        dp2reg_sat_count,
    output logic               cacc2glb_done_intr
);

    // -------------------------------------------------------------------------
    // 1. u_assembly_buffer: 32 x 34-bit Intermediate Partial-Sum Scratchpad
    // -------------------------------------------------------------------------
    logic signed [33:0] abuf_mem [ABUF_DEPTH];
    logic signed [33:0] prev_partial_sum;
    logic signed [33:0] new_partial_sum;

    assign prev_partial_sum = channel_first ? 34'sd0 : abuf_mem[abuf_addr];
    assign new_partial_sum  = prev_partial_sum + {{14{mac2accu_data[19]}}, mac2accu_data};

    always_ff @(posedge clk) begin
        if (mac2accu_pvld && !channel_end) begin
            abuf_mem[abuf_addr] <= new_partial_sum;
        end
    end

    // -------------------------------------------------------------------------
    // 2. u_calculator: Truncation, 32-bit Signed Saturation & Overflow Counter
    // -------------------------------------------------------------------------
    logic signed [33:0] shifted_val;
    logic signed [31:0] final_sat_val;
    logic               is_saturated;

    always_comb begin
        shifted_val = new_partial_sum >>> cfg_truncate;
        if (shifted_val > 34'sd2147483647) begin
            final_sat_val = 32'sh7FFF_FFFF;
            is_saturated  = 1'b1;
        end else if (shifted_val < -34'sd2147483648) begin
            final_sat_val = 32'sh8000_0000;
            is_saturated  = 1'b1;
        end else begin
            final_sat_val = shifted_val[31:0];
            is_saturated  = 1'b0;
        end
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            dp2reg_sat_count <= 32'd0;
        else if (sat_count_clr)
            dp2reg_sat_count <= 32'd0;
        else if (mac2accu_pvld && channel_end && is_saturated)
            dp2reg_sat_count <= dp2reg_sat_count + 32'd1;
    end

    // -------------------------------------------------------------------------
    // 3. u_delivery_buffer & u_delivery_ctrl: Egress FIFO & Flow Control
    // -------------------------------------------------------------------------
    logic [32:0] dbuf_fifo [DBUF_DEPTH]; // {layer_end, 32-bit data}
    logic [$clog2(DBUF_DEPTH)-1:0] wr_ptr, rd_ptr;
    logic [$clog2(DBUF_DEPTH):0]   fifo_count;

    logic push_en, pop_en;
    assign push_en = mac2accu_pvld && channel_end && (fifo_count < DBUF_DEPTH);
    assign pop_en  = cacc2sdp_valid && cacc2sdp_ready;

    assign cacc2sdp_valid     = (fifo_count > 0);
    assign cacc2sdp_data      = dbuf_fifo[rd_ptr][31:0];
    assign cacc2sdp_layer_end = dbuf_fifo[rd_ptr][32];

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr     <= '0;
            rd_ptr     <= '0;
            fifo_count <= '0;
        end else begin
            if (push_en) begin
                dbuf_fifo[wr_ptr] <= {layer_end, final_sat_val};
                wr_ptr            <= wr_ptr + 1'b1;
            end
            if (pop_en) begin
                rd_ptr <= rd_ptr + 1'b1;
            end
            case ({push_en, pop_en})
                2'b10:   fifo_count <= fifo_count + 1'b1;
                2'b01:   fifo_count <= fifo_count - 1'b1;
                default: fifo_count <= fifo_count;
            endcase
        end
    end

    // Return credit to CSC & fire GLB done interrupt when SDP consumes final beat
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            accu2sc_credit_vld <= 1'b0;
            cacc2glb_done_intr <= 1'b0;
        end else begin
            accu2sc_credit_vld <= pop_en;
            cacc2glb_done_intr <= pop_en && cacc2sdp_layer_end;
        end
    end

endmodule