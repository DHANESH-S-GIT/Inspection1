# Simple Register & APB Register File Verification

Starter hardware verification practice built and simulated on **EDA Playground** using **Icarus Verilog 12.0** and **EPWave**.

## Contents
- `design.sv` — Minimal synchronous register (`simple_reg`) with `clk`, `rst_n`, `we`, `re`, `wdata`, and `rdata`.
- `testbench.sv` — Directed testbench verifying reset release, write on `we`, read on `re`, VCD dumping, and console readback.
- `inspection1waveform.png` — EPWave capture showing `rdata` updating to `1234_5678` after reset, write, and read edges.

## How to Run (EDA Playground)
1. Paste `design.sv` and `testbench.sv` into their respective panes.
2. Select **Icarus Verilog 12.0** (`-Wall -g2012`) and enable **Open EPWave after run**.
3. Click **Run** and check the **Log** tab for `rdata = 12345678` along with the waveform transitions.

## Scope & Next Steps
- **Current scope:** Warm-up for clocking, active-low reset, synchronous read/write timing, and filtered waveform debugging.
- **Next steps:** Scale back to the multi-address APB register file with `pready` wait states, `PSLVERR` checks, self-checking scoreboards, and SVA protocol assertions.