`timescale 1ns / 1ps

module nvdla_slcg_gate (
    input  logic clk_in,
    input  logic rst_n,
    input  logic slcg_en_src_0,      // Layer op_en from regfile
    input  logic slcg_en_src_1,      // Precision/lane active enable from assembly_ctrl
    input  logic dft_clk_ovr_on,     // Test/debug override bypass
    output logic clk_gated
);
    logic enable_comb;
    logic enable_latched;

    assign enable_comb = (slcg_en_src_0 & slcg_en_src_1) | dft_clk_ovr_on;

    // Glitch-free negative-edge latch before AND gate (standard ASIC ICG topology)
    always_latch begin
        if (!rst_n)
            enable_latched <= 1'b0;
        else if (!clk_in)
            enable_latched <= enable_comb;
    end

    assign clk_gated = clk_in & enable_latched;

endmodule