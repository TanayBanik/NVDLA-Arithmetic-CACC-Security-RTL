# NVDLA-Inspired CMAC/CACC Arithmetic & Weight-Obfuscation RTL Engine

Synthesizable **SystemVerilog** hardware accelerator subsystem modeled after the **NVIDIA Deep Learning Accelerator (NVDLA)** Convolution MAC (`CMAC`) and Convolution Accumulator (`CACC`) partitions. This design integrates **Radix-4 Modified Booth multiplication**, a **Carry-Save Adder (CSA) compressor reduction tree**, **34-bit high-precision multi-channel accumulation**, **Sub-Level Clock Gating (`SLCG`)**, and **on-chip key-controlled weight de-obfuscation** to protect neural network weights against IP extraction and probing attacks.

---

## Key Architectural Highlights

* **On-Chip Weight De-Obfuscation (`cmac_booth_csa_core.sv`):** Protects stored model weights prior to MAC execution using a 64-bit hardware key (`obf_key`) with bit-rotation and byte-wise XOR unmasking. Unauthorized or incorrect keys produce randomized outputs without leaking true tensor results.
* **Custom Radix-4 Booth & CSA Reduction Tree (`cmac_booth_csa_core.sv`):** Implements 8 parallel INT8 MAC lanes using Radix-4 Booth recoding and multi-level 3:2 Carry-Save Adder (CSA) trees followed by a final Carry-Propagate Adder (CPA) merge—synthesizing cleanly into **pure logic (0 DSP slices)** for transparent PPA evaluation.
* **NVDLA-Style CACC Datapath (`cacc_accum_ctrl_slice.sv`):**
  * **Assembly Scratchpad (`u_assembly_buffer`):** 32-entry × 34-bit intermediate partial-sum storage maintaining full dynamic range across multi-pass channel accumulations.
  * **Calculator & Saturation Unit (`u_calculator`):** Performs configurable right-shift truncation (`cfg_truncate`), 32-bit signed saturation clamping (`[-2^31, 2^31 - 1]`), and saturation overflow tracking (`dp2reg_sat_count`).
  * **Delivery FIFO & Credit Flow Control (`u_delivery_buffer` / `u_delivery_ctrl`):** Buffers finalized 32-bit results for the downstream Single Data Processor (`cacc2sdp_*`), returns upstream credits (`accu2sc_credit_vld`), and triggers layer completion interrupts (`cacc2glb_done_intr`).
* **Sub-Level Clock Gating (`nvdla_slcg_gate.sv`):** Glitch-free negative-edge latch + AND clock-gating cell (`u_slcg_op`) that freezes internal datapath toggling when `reg2dp_op_en = 0`.

---

## System Architecture & RTL Schematic

```text
[Activations (8×8b)] ──► ┌───────────────────────────┐
                         │  cmac_booth_csa_core.sv   │  (Key-XOR De-Obfuscation +
[Obfuscated Weights] ──► │  (u_cmac_core)            │   Radix-4 Booth + 3:2 CSA Tree)
         ▲               └─────────────┬─────────────┘
   [obf_key[63:0]]                     │ mac2accu_data[19:0]
                                       ▼
                         ┌───────────────────────────┐
[SLCG Clock Gate] ─────► │ cacc_accum_ctrl_slice.sv  │  (34-bit Assembly Buffer,
(nvdla_slcg_gate.sv)     │  (u_cacc_slice)           │   Truncation/Saturation &
                         └─────────────┬─────────────┘   Delivery FIFO + Credit Control)
                                       │ cacc2sdp_data[31:0]
                                       ▼
                         [Downstream SDP / GLB Interrupt]
