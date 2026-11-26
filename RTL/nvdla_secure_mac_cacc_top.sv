`timescale 1ns / 1ps

module nvdla_secure_mac_cacc_top #(
    parameter int LANES = 8
)(
    input  logic               nvdla_core_clk,
    input  logic               nvdla_core_rstn,
    // Register / Control Interface (CSB)
    input  logic               reg2dp_op_en,
    input  logic               slcg_cell_en,
    input  logic               dft_clk_ovr_on,
    input  logic [4:0]         cfg_truncate,
    input  logic               sat_count_clr,
    // Security Key Interface
    input  logic [63:0]        obf_key,
    input  logic               obf_enable,
    // Input Stream from CSC
    input  logic               sc2mac_pvld,
    input  logic [LANES-1:0]   sc2mac_mask,
    input  logic signed [7:0]  sc2mac_dat [LANES],
    input  logic [7:0]         sc2mac_wt_obf [LANES],
    input  logic [4:0]         accu_abuf_addr,
    input  logic               accu_channel_first,
    input  logic               accu_channel_end,
    input  logic               accu_layer_end,
    // Output Stream to SDP
    input  logic               cacc2sdp_ready,
    output logic               cacc2sdp_valid,
    output logic signed [31:0] cacc2sdp_data,
    output logic               cacc2sdp_layer_end,
    // Status & Credits
    output logic               accu2sc_credit_vld,
    output logic [31:0]        dp2reg_sat_count,
    output logic               cacc2glb_done_intr
);

    logic gated_op_clk;
    logic mac2accu_pvld;
    logic signed [19:0] mac2accu_data;

    // Sub-Level Clock Gating (SLCG)
    nvdla_slcg_gate u_slcg_op (
        .clk_in         (nvdla_core_clk),
        .rst_n          (nvdla_core_rstn),
        .slcg_en_src_0  (reg2dp_op_en),
        .slcg_en_src_1  (slcg_cell_en),
        .dft_clk_ovr_on (dft_clk_ovr_on),
        .clk_gated      (gated_op_clk)
    );

    // CMAC Partition Compute Core
    cmac_booth_csa_core #(
        .LANES(LANES)
    ) u_cmac_core (
        .clk           (gated_op_clk),
        .rst_n         (nvdla_core_rstn),
        .in_valid      (sc2mac_pvld),
        .in_mask       (sc2mac_mask),
        .act_data      (sc2mac_dat),
        .wt_obf_data   (sc2mac_wt_obf),
        .obf_key       (obf_key),
        .obf_enable    (obf_enable),
        .mac2accu_pvld (mac2accu_pvld),
        .mac2accu_data (mac2accu_data)
    );

    // Pipeline alignment of CACC control tags to match 2-cycle CMAC latency
    logic [4:0] addr_d1, addr_d2;
    logic       ch_first_d1, ch_first_d2;
    logic       ch_end_d1, ch_end_d2;
    logic       layer_end_d1, layer_end_d2;

    always_ff @(posedge gated_op_clk or negedge nvdla_core_rstn) begin
        if (!nvdla_core_rstn) begin
            {addr_d1, addr_d2}         <= '0;
            {ch_first_d1, ch_first_d2} <= '0;
            {ch_end_d1, ch_end_d2}     <= '0;
            {layer_end_d1, layer_end_d2} <= '0;
        end else begin
            addr_d1      <= accu_abuf_addr;      addr_d2      <= addr_d1;
            ch_first_d1  <= accu_channel_first;  ch_first_d2  <= ch_first_d1;
            ch_end_d1    <= accu_channel_end;    ch_end_d2    <= ch_end_d1;
            layer_end_d1 <= accu_layer_end;      layer_end_d2 <= layer_end_d1;
        end
    end

    // CACC Partition Accumulation & Delivery Core
    cacc_accum_ctrl_slice u_cacc_slice (
        .clk                (gated_op_clk),
        .rst_n              (nvdla_core_rstn),
        .mac2accu_pvld      (mac2accu_pvld),
        .mac2accu_data      (mac2accu_data),
        .abuf_addr          (addr_d2),
        .channel_first      (ch_first_d2),
        .channel_end        (ch_end_d2),
        .layer_end          (layer_end_d2),
        .cfg_truncate       (cfg_truncate),
        .sat_count_clr      (sat_count_clr),
        .cacc2sdp_ready     (cacc2sdp_ready),
        .cacc2sdp_valid     (cacc2sdp_valid),
        .cacc2sdp_data      (cacc2sdp_data),
        .cacc2sdp_layer_end (cacc2sdp_layer_end),
        .accu2sc_credit_vld (accu2sc_credit_vld),
        .dp2reg_sat_count   (dp2reg_sat_count),
        .cacc2glb_done_intr (cacc2glb_done_intr)
    );

endmodule