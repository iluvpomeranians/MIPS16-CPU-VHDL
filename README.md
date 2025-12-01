# MIPS-Compatible VHDL CPU

A modular, synthesizable MIPS-style RISC CPU implemented entirely in
VHDL. The design includes a complete single-cycle datapath featuring:

-   ALU (arithmetic, logical, comparison operations)
-   Register file (dual-read, single-write)
-   Program counter and next-address logic
-   Sign-extension unit
-   Instruction and data caches (simple memory models)
-   Modular datapath interconnects
-   Top-level FPGA wrapper for the Nexys A7 board
-   Simulation testbenches for component-level verification

This project demonstrates digital design fundamentals including datapath
construction, control signal generation, memory interfacing, VHDL
modularity, and FPGA-ready synthesis.

## Directory Structure

    src/          — Synthesizable VHDL modules  
    sim/          — Testbenches and simulation scripts  
    project/fpga/ — Nexys A7 top-level and constraint files  
    docs/         — Diagrams and documentation  

## Simulation

Testbenches can be executed using ModelSim/Questa with the `.do` scripts
in the `sim/` directory. Waveform configuration and clock stimulus files
are included.

## Synthesis / FPGA

The `project/fpga/` directory contains:

-   nexysA7_top.vhd --- top-level wrapper for the FPGA\
-   constraints.xdc --- pin mapping for the Nexys A7 board

These files can be imported into Xilinx Vivado for synthesis targeting
the XC7A100T.

## License

MIT License.
