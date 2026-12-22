# RV32IM 5-Stage Pipelined Processor (`CO5020` — Group 3)

A custom **32-bit RISC-V (`RV32IM`)** pipelined processor designed and verified in simulation for **CO5020 (Advanced Computer Architecture)**.

> For instructions on compiling, simulating, and viewing waveforms for both **Verilog HDL** and **VHDL**, see [DEV_GUIDE.md](./DEV_GUIDE.md).

---

## Architecture Overview

- **ISA Target:** **RV32IM** (45 instructions total)
  - **RV32I Base Integer (37 instructions):** Register-register & register-immediate ALU ops, shifts, comparisons, byte/halfword/word loads and stores, all 6 conditional branches, `JAL`, `JALR`, `LUI`, and `AUIPC`.
  - **RV32M Multiply/Divide Extension (8 instructions):** `MUL`, `MULH`, `MULHSU`, `MULHU`, `DIV`, `DIVU`, `REM`, `REMU`.
- **Pipeline:** Classic 5-stage pipeline — `IF` (Instruction Fetch) → `ID` (Decode & Register Read) → `EX` (Execute & Branch/Address Calc) → `MEM` (Data Memory Access) → `WB` (Write-Back).
- **Register File:** 32 × 32-bit registers (`x0`–`x31`) with `x0` hardwired to `0x00000000`.
- **Memory Model:** Separate Instruction Memory (`IMEM`) and Data Memory (`DMEM`) with a `busy`/`stall` handshake, 32-bit byte-addressed, **little-endian**.
- **Reset Behavior:** Synchronous reset initializing `PC` to `0x00000000`.
- **Hazard Handling:** Data forwarding (`EX/MEM → EX`, `MEM/WB → EX`), load-use hazard detection & pipeline stalling, and control-hazard flushing on taken branches/jumps.

---

## Repository Structure

```text
├── docs/                           # Architecture notes, ISA matrix, reference PDFs, Draw.io diagrams
│   ├── instruction_support_matrix.md
│   └── risc-v-not-pipelined.drawio
├── src/
│   └── rtl/
│       ├── verilog-HDL/            # Verilog HDL modules
│       │   └── tb/                 # Verilog testbenches
│       └── VHDL/                   # VHDL-2008 modules
│           └── tb/                 # VHDL testbenches
├── programs/                       # Assembly test programs & custom assembler outputs
├── scripts/                        # Build, simulation, and helper scripts
├── DEV_GUIDE.md                    # How to compile, simulate, and view waveforms (Verilog & VHDL)
└── README.md
```

---

## Project Milestones

1. **Part 1 — Planning & Architecture:** Instruction support matrix ([docs/instruction_support_matrix.md](./docs/instruction_support_matrix.md)), pipeline datapath & control diagrams, and verification plan.
2. **Part 2 — Core Hardware Units:** Individual RTL units and unit testbenches (ALU, Register File, Immediate Generator, Control Unit, Decoder, Memory interfaces).
3. **Part 3 — Pipeline Integration:** 5-stage pipeline integration (`IF/ID`, `ID/EX`, `EX/MEM`, `MEM/WB`), instruction/data memory integration, custom assembler, and `NOP`-padded test programs.
4. **Part 4 — Hazard Handling & Full Verification:** Forwarding unit, load-use stall logic, branch/jump flush logic, directed hazard test suite, and final architecture documentation.

