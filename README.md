# Verilog Digital Circuits

Verilog design + testbench for combinational digital circuits, written
while learning HDL for Embedded Systems & VLSI/FPGA. Every design is
paired with a self-checking-style testbench and verified through
simulation (Xilinx Vivado / Icarus Verilog).

## Contents

| Folder | Circuit | Design | Testbench |
|--------|---------|--------|-----------|
| `01-basic-gates/` | NOT, AND, OR, NAND, NOR, XOR, XNOR | `basic_gates.v` | `tb_basic_gates.v` |
| `02-adder-subtractor/` | Half/full adder, half/full subtractor | `adder_subtractor.v` | `tb_adder_subtractor.v` |
| `03-mux-demux/` | 2x1, 4x1, 8x1, 16x1 MUX | `mux_all.v` | `tb_mux_all.v` |
| `03-mux-demux/` | 1x2, 1x4, 1x8, 1x16 DEMUX | `demux_all.v` | `tb_demux_all.v` |
| `04-encoder-decoder/` | 4-to-2, 8-to-3, 16-to-4 encoder (with `valid`) | `encoder_all.v` | `tb_encoder_all.v` |
| `04-encoder-decoder/` | Priority encoder (highest active input wins) | `priority_encoder_all.v` | `tb_priority_encoder_all.v` |
| `04-encoder-decoder/` | 2-to-4, 3-to-8, 4-to-16 decoder (with enable) | `decoder_all.v` | `tb_decoder_all.v` |

Related circuit sizes are grouped in a single module with one combined
testbench, e.g. all four multiplexers live in `mux_all`.

## How to Run

**In Vivado:**
1. Create a project and add the design file under **Design Sources**.
2. Add the matching `tb_*.v` file under **Simulation Sources**.
3. Set the testbench as simulation top and run **Behavioral Simulation**.
4. Check the waveform / Tcl console output against the truth table.

**With Icarus Verilog:**
```bash
iverilog -o sim.vvp 03-mux-demux/mux_all.v 03-mux-demux/tb_mux_all.v
vvp sim.vvp
```

## Concepts Covered
- Gate level, dataflow, behavioral and structural modeling styles
- `assign`, `always @(*)`, `case`, `if-else` priority logic
- One-hot encoding/decoding, `valid` and enable signals
- Testbench writing: stimulus generation, `$monitor`, loop-based checks

## Author
Ronak — EC student (GTU), learning Embedded Systems & VLSI/FPGA.
