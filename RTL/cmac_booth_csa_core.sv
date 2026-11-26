`timescale 1ns / 1ps

module cmac_booth_csa_core #(
    parameter int LANES = 8
)(
    input  logic                      clk,
    input  logic                      rst_n,
    input  logic                      in_valid,
    input  logic [LANES-1:0]          in_mask,
    input  logic signed [7:0]         act_data [LANES],
    input  logic [7:0]                wt_obf_data [LANES],
    input  logic [63:0]               obf_key,
    input  logic                      obf_enable,
    output logic                      mac2accu_pvld,
    output logic signed [19:0]        mac2accu_data
);

    // -------------------------------------------------------------------------
    // Stage 1: On-Chip Weight De-Obfuscation & Input Retiming
    // -------------------------------------------------------------------------
    logic signed [7:0] act_reg [LANES];
    logic signed [7:0] wt_reg  [LANES];
    logic              vld_s1;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            vld_s1 <= 1'b0;
            for (int i = 0; i < LANES; i++) begin
                act_reg[i] <= 8'sd0;
                wt_reg[i]  <= 8'sd0;
            end
        end else begin
            vld_s1 <= in_valid;
            for (int i = 0; i < LANES; i++) begin
                logic [7:0] key_byte;
                logic [7:0] rotated_wt;
                logic [7:0] deobf_wt;
                key_byte   = obf_key[(i*8) +: 8];
                rotated_wt = {wt_obf_data[i][5:0], wt_obf_data[i][7:6]};
                deobf_wt   = obf_enable ? (rotated_wt ^ key_byte) : wt_obf_data[i];

                act_reg[i] <= in_mask[i] ? act_data[i] : 8'sd0;
                wt_reg[i]  <= in_mask[i] ? $signed(deobf_wt) : 8'sd0;
            end
        end
    end

    // -------------------------------------------------------------------------
    // Stage 2: Radix-4 Booth Encoding & Partial Product Generation
    // -------------------------------------------------------------------------
    logic signed [15:0] booth_pp [LANES][4];

    always_comb begin
        for (int i = 0; i < LANES; i++) begin
            logic [8:0] w_ext;
            w_ext = {wt_reg[i], 1'b0};
            for (int b = 0; b < 4; b++) begin
                logic [2:0] triplet;
                logic signed [9:0] mag;
                triplet = w_ext[(2*b) +: 3];
                case (triplet)
                    3'b000, 3'b111: mag = 10'sd0;
                    3'b001, 3'b010: mag = {{2{act_reg[i][7]}}, act_reg[i]};
                    3'b011:         mag = {{1{act_reg[i][7]}}, act_reg[i], 1'b0};
                    3'b100:         mag = -({{1{act_reg[i][7]}}, act_reg[i], 1'b0});
                    3'b101, 3'b110: mag = -({{2{act_reg[i][7]}}, act_reg[i]});
                    default:        mag = 10'sd0;
                endcase
                booth_pp[i][b] = $signed({{6{mag[9]}}, mag}) <<< (2 * b);
            end
        end
    end

    // -------------------------------------------------------------------------
    // Stage 3: Carry-Save Adder (3:2 CSA) Reduction Tree & Final CPA Merge
    // -------------------------------------------------------------------------
    logic signed [19:0] lane_prod [LANES];
    logic signed [19:0] csa_s1_sum_0, csa_s1_carry_0;
    logic signed [19:0] csa_s1_sum_1, csa_s1_carry_1;
    logic signed [19:0] csa_s2_sum, csa_s2_carry;
    logic signed [19:0] csa_s3_sum, csa_s3_carry;
    logic signed [19:0] tree_sum;

    always_comb begin
        for (int i = 0; i < LANES; i++) begin
            logic signed [15:0] s_a, c_a, s_b, c_b;
            s_a = booth_pp[i][0] ^ booth_pp[i][1] ^ booth_pp[i][2];
            c_a = ((booth_pp[i][0] & booth_pp[i][1]) |
                   (booth_pp[i][1] & booth_pp[i][2]) |
                   (booth_pp[i][0] & booth_pp[i][2])) << 1;

            s_b = s_a ^ c_a ^ booth_pp[i][3];
            c_b = ((s_a & c_a) |
                   (c_a & booth_pp[i][3]) |
                   (s_a & booth_pp[i][3])) << 1;

            lane_prod[i] = $signed({{4{s_b[15]}}, s_b}) + $signed({{4{c_b[15]}}, c_b});
        end

        // CSA Level 1: Group A (lanes 0, 1, 2) and Group B (lanes 3, 4, 5)
        csa_s1_sum_0   = lane_prod[0] ^ lane_prod[1] ^ lane_prod[2];
        csa_s1_carry_0 = ((lane_prod[0] & lane_prod[1]) |
                          (lane_prod[1] & lane_prod[2]) |
                          (lane_prod[0] & lane_prod[2])) <<< 1;

        csa_s1_sum_1   = lane_prod[3] ^ lane_prod[4] ^ lane_prod[5];
        csa_s1_carry_1 = ((lane_prod[3] & lane_prod[4]) |
                          (lane_prod[4] & lane_prod[5]) |
                          (lane_prod[3] & lane_prod[5])) <<< 1;

        // CSA Level 2
        csa_s2_sum   = csa_s1_sum_0 ^ csa_s1_carry_0 ^ csa_s1_sum_1;
        csa_s2_carry = ((csa_s1_sum_0 & csa_s1_carry_0) |
                        (csa_s1_carry_0 & csa_s1_sum_1) |
                        (csa_s1_sum_0 & csa_s1_sum_1)) <<< 1;

        // CSA Level 3
        csa_s3_sum   = csa_s2_sum ^ csa_s2_carry ^ csa_s1_carry_1;
        csa_s3_carry = ((csa_s2_sum & csa_s2_carry) |
                        (csa_s2_carry & csa_s1_carry_1) |
                        (csa_s2_sum & csa_s1_carry_1)) <<< 1;

        // Final Carry-Propagate Merge including lanes 6 and 7
        tree_sum = csa_s3_sum + csa_s3_carry + lane_prod[6] + lane_prod[7];
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mac2accu_pvld <= 1'b0;
            mac2accu_data <= 20'sd0;
        end else begin
            mac2accu_pvld <= vld_s1;
            mac2accu_data <= tree_sum;
        end
    end

endmodule