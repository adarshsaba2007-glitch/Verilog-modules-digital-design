# Verilog-modules-digital-design
Basic digital design circuits (combinational and sequential ...) in Verilog HDL using Vivado

## 📂 Modules Included
* **`16_bit_csa/`** – 16-bit Carry Select Adder (CSA) RTL design and testbench evaluating parallel carry-selection paths to reduce carry-propagation delay across wider operands.
* **`4bit_cla/`** – 4-bit Carry Look-Ahead Adder (CLA) RTL design and testbench computing carry signals via generate/propagate logic for faster addition than ripple-carry structures.
* **`3_to_8_using_2_to_4_decoders/`** – Hierarchical 3-to-8 decoder built by instantiating `2_to_4_decoder` sub-modules with enable/select decoding and testbench verification.
* **`encoder_8x3/`** – 8-to-3 encoder RTL design and testbench mapping active inputs to a 3-bit binary output code.
* **`flipflop/`** – Sequential flip-flop RTL design and testbench verifying state storage and clock/reset behavior.
