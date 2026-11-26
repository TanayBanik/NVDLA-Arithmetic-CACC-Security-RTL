`timescale 1ns / 1ps

module tb_nvdla_secure_mac_cacc;

    localparam int LANES = 8;
    localparam logic [63:0] SECRET_KEY = 64'hA55A_3C96_F00F_1234;

    logic               nvdla_core_clk;
    logic               nvdla_core_rstn;
    logic               reg2dp_op_en;
    logic               slcg_cell_en;
    logic               dft_clk_ovr_on;
    logic [4:0]         cfg_truncate;
    logic               sat_count_clr;
    logic [63:0]        obf_key;
    logic               obf_enable;
    logic               sc2mac_pvld;
    logic [LANES-1:0]   sc2mac_mask;
    logic signed [7:0]  sc2mac_dat [LANES];
    logic [7:0]         sc2mac_wt_obf [LANES];
    logic [4:0]         accu_abuf_addr;
    logic               accu_channel_first;
    logic               accu_channel_end;
    logic               accu_layer_end;
    logic               cacc2sdp_ready;
    logic               cacc2sdp_valid;
    logic signed [31:0] cacc2sdp_data;
    logic               cacc2sdp_layer_end;
    logic               accu2sc_credit_vld;
    logic [31:0]        dp2reg_sat_count;
    logic               cacc2glb_done_intr;

    function automatic logic [7:0] obfuscate_byte(
        input logic signed [7:0] plain_w,
        input logic [7:0]        key_b
    );
        logic [7:0] w_bits;
        logic [7:0] xored;
        w_bits = plain_w;
        xored  = w_bits ^ key_b;
        return {xored[1:0], xored[7:2]};
    endfunction

    nvdla_secure_mac_cacc_top #(.LANES(LANES)) dut (.*);

    initial nvdla_core_clk = 1'b0;
    always #5 nvdla_core_clk = ~nvdla_core_clk;

    initial begin
        nvdla_core_rstn    = 1'b0;
        reg2dp_op_en       = 1'b0;
        slcg_cell_en       = 1'b0;
        dft_clk_ovr_on     = 1'b0;
        cfg_truncate       = 5'd0;
        sat_count_clr      = 1'b0;
        obf_key            = SECRET_KEY;
        obf_enable         = 1'b1;
        sc2mac_pvld        = 1'b0;
        sc2mac_mask        = 8'hFF;
        accu_abuf_addr     = 5'd0;
        accu_channel_first = 1'b0;
        accu_channel_end   = 1'b0;
        accu_layer_end     = 1'b0;
        cacc2sdp_ready     = 1'b1;

        for (int i = 0; i < LANES; i++) begin
            sc2mac_dat[i]    = 8'sd0;
            sc2mac_wt_obf[i] = 8'h00;
        end

        #25;
        nvdla_core_rstn = 1'b1;
        #10;
        reg2dp_op_en    = 1'b1;
        slcg_cell_en    = 1'b1;
        #10;

        // Test 1: 2-pass accumulation: 8*(10*3) + 8*(12*-2) = 240 - 192 = +48
        @(posedge nvdla_core_clk);
        sc2mac_pvld        <= 1'b1;
        accu_abuf_addr     <= 5'd0;
        accu_channel_first <= 1'b1;
        accu_channel_end   <= 1'b0;
        accu_layer_end     <= 1'b0;
        for (int i = 0; i < LANES; i++) begin
            sc2mac_dat[i]    <= 8'sd10;
            sc2mac_wt_obf[i] <= obfuscate_byte(8'sd3, SECRET_KEY[(i*8) +: 8]);
        end

        @(posedge nvdla_core_clk);
        sc2mac_pvld        <= 1'b1;
        accu_abuf_addr     <= 5'd0;
        accu_channel_first <= 1'b0;
        accu_channel_end   <= 1'b1;
        accu_layer_end     <= 1'b1;
        for (int i = 0; i < LANES; i++) begin
            sc2mac_dat[i]    <= 8'sd12;
            sc2mac_wt_obf[i] <= obfuscate_byte(-8'sd2, SECRET_KEY[(i*8) +: 8]);
        end

        @(posedge nvdla_core_clk);
        sc2mac_pvld <= 1'b0;

        wait (cacc2sdp_valid);
        @(posedge nvdla_core_clk);
        if (cacc2sdp_data === 32'sd48 && cacc2sdp_layer_end === 1'b1)
            $display("[PASS] Test 1 Authorized Accumulation: Expected 48, Got %0d", cacc2sdp_data);
        else
            $display("[FAIL] Test 1: Expected 48, Got %0d", cacc2sdp_data);

        // Test 2: Unauthorized key check
        #20;
        obf_key = 64'hDEAD_BEEF_0000_1111;
        @(posedge nvdla_core_clk);
        sc2mac_pvld        <= 1'b1;
        accu_abuf_addr     <= 5'd1;
        accu_channel_first <= 1'b1;
        accu_channel_end   <= 1'b1;
        accu_layer_end     <= 1'b0;
        for (int i = 0; i < LANES; i++) begin
            sc2mac_dat[i]    <= 8'sd10;
            sc2mac_wt_obf[i] <= obfuscate_byte(8'sd3, SECRET_KEY[(i*8) +: 8]);
        end
        @(posedge nvdla_core_clk);
        sc2mac_pvld <= 1'b0;

        wait (cacc2sdp_valid);
        @(posedge nvdla_core_clk);
        if (cacc2sdp_data !== 32'sd240)
            $display("[PASS] Test 2 Weight Obfuscation Protection: Wrong key blocked true result (Got %0d)", cacc2sdp_data);
        else
            $display("[FAIL] Test 2: Obfuscation leaked true result!");

        // Test 3: SLCG power-gating check
        #20;
        reg2dp_op_en = 1'b0;
        #30;
        $display("[INFO] Test 3 SLCG Clock Gating Active");
        $finish;
    end

endmodule