# Tiny AI Accelerator: INT8 Systolic Array (RTL to GDSII)

A small matrix-multiplication accelerator built with free, open-source tools on a laptop. It goes from a single MAC unit to a 4x4 systolic array, then through synthesis and chip layout.

## What I built
1. **MAC unit**: 8-bit signed multiply-accumulate (`mac.v`)
2. **Processing element (PE)**: MAC plus registers that pass data to its neighbours (`pe.v`)
3. **2x2 array**: four PEs, checked by hand (`array2x2.v`)
4. **4x4 systolic array**: 16 PEs built with generate loops (`array4x4.v`)
5. **Synthesis**: Yosys, generic gates
6. **Layout**: LibreLane with SkyWater 130 nm

## Tools
Icarus Verilog, GTKWave, Python 3, Yosys, LibreLane (Nix), KLayout, WSL2 Ubuntu.

## Verification
- MAC and PE tested with directed inputs, checked in GTKWave
- 2x2 array gives [[19, 22], [43, 50]] for A=[[1,2],[3,4]], B=[[5,6],[7,8]]
- 4x4 array passed **1000 random signed INT8 matrix multiplications**, compared against Python (`gen.py` makes the tests and expected answers)

## Synthesis (Yosys, generic gates)
- One PE: 1107 cells
- 4x4 array: 11,369 reported cells, of which 16 are `$scopeinfo` bookkeeping entries, so about 11,353 real cells
- 704 flip-flops
- No technology library was used here, so these are generic gates

## Layout (LibreLane, SkyWater 130 nm)
- Clock target: 20 ns (50 MHz), die area 1000 x 1000 um
- **DRC, LVS and antenna checks all passed**
- Flow runtime: about 39 minutes on a laptop
- Instance count 255,591 and instance area about 0.97 mm2, including tap and filler cells added by the flow
- Estimated total power about 12.5 mW (default switching activity, not measured)
- Layout viewed in KLayout: see `array4x4_layout_picture.png` in this repository

## Timing
- Typical corner (25 C, 1.8 V): setup slack +7.5 ns, hold clean
- Fast corner: setup slack +10.6 ns
- Slow corner (100 C, 1.6 V): setup slack **-0.92 ns**, 25 violating paths
- So 50 MHz is met at typical conditions but not closed in the slowest corner. Next step: relax the clock to about 22 ns, or pipeline the multiplier.

## Screenshots
See the png and webp pictures in this repository.

## How to run the simulation
Compile with iverilog (use -g2012 for the 4x4 files), run with vvp, and view waves with GTKWave.
