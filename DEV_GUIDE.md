# Developer & Simulation Guide

This guide explains how to compile, run simulations, and inspect waveforms for both **Verilog HDL** and **VHDL** files in this repository.

---

## 1. Required Tools

| Tool | Purpose | Language |
| :--- | :--- | :--- |
| **Icarus Verilog (`iverilog`, `vvp`)** | Compile and simulate Verilog designs | Verilog HDL |
| **GHDL (`ghdl`)** | Analyze, elaborate, and simulate VHDL-2008 designs | VHDL |
| **GTKWave (`gtkwave`)** | Inspect `.vcd` and `.ghw` simulation waveforms | Both |
| **Python 3 (`python`)** | Custom assembler and test automation scripts | Tooling |

Verify your tools are available from the repository root:

```powershell
iverilog -V
ghdl --version
gtkwave --version
python --version
```

---

## 2. Verilog HDL Workflow (`iverilog` + `vvp` + `gtkwave`)

Verilog RTL files live in `src/rtl/verilog-HDL/` and testbenches live in `src/rtl/verilog-HDL/tb/`.

### Step 1: Compile design + testbench

```powershell
iverilog -Wall -o build_sim.vvp src/rtl/verilog-HDL/<module>.v src/rtl/verilog-HDL/tb/<module>-tb.v
```

If your design has multiple source files (e.g., top-level CPU + submodules), list all required `.v` files:

```powershell
iverilog -Wall -o build_sim.vvp src/rtl/verilog-HDL/*.v src/rtl/verilog-HDL/tb/<top>-tb.v
```

> **Tip:** Add `-g2012` if you ever use SystemVerilog testbench constructs (`logic`, `always_comb`, etc.).

### Step 2: Run the simulation

```powershell
vvp build_sim.vvp
```

### Step 3: View waveforms in GTKWave

Make sure your Verilog testbench dumps a `.vcd` file inside an `initial` block:

```verilog
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, <testbench_module_name>);
end
```

Then open the generated `.vcd` file:

```powershell
gtkwave wave.vcd
```

---

## 3. VHDL Workflow (`ghdl` + `gtkwave`)

VHDL RTL files live in `src/rtl/VHDL/` and testbenches live in `src/rtl/VHDL/tb/`. This project targets **VHDL-2008** (`--std=08`).

### Step 1: Analyze (compile) files in dependency order

Packages must be analyzed **before** entities that use them, and submodules **before** top-level modules/testbenches:

```powershell
mkdir -Force build_vhdl | Out-Null

# 1. Shared package(s) first (if present)
ghdl -a --std=08 --workdir=build_vhdl src/rtl/VHDL/rv32im_pkg.vhd

# 2. Design entity/entities
ghdl -a --std=08 --workdir=build_vhdl src/rtl/VHDL/<module>.vhd

# 3. Testbench
ghdl -a --std=08 --workdir=build_vhdl src/rtl/VHDL/tb/<module>-tb.vhd
```

### Step 2: Elaborate the testbench entity

Use the **entity name** inside `<module>-tb.vhd` (not the filename):

```powershell
ghdl -e --std=08 --workdir=build_vhdl <tb_entity_name>
```

### Step 3: Run the simulation & dump waveforms

Export a GHDL waveform (`.ghw`, preserves VHDL enums and records cleanly) or `.vcd`:

```powershell
# Recommended for VHDL (supports enums, records, std_logic_vector):
ghdl -r --std=08 --workdir=build_vhdl <tb_entity_name> --wave=build_vhdl/wave.ghw

# Alternative VCD output:
ghdl -r --std=08 --workdir=build_vhdl <tb_entity_name> --vcd=build_vhdl/wave.vcd
```

> **Tip:** If your testbench has a free-running clock without a stop condition, add `--stop-time=1us` to `ghdl -r`.

### Step 4: View waveforms in GTKWave

```powershell
gtkwave build_vhdl/wave.ghw
```

### Cleaning VHDL build artifacts

```powershell
ghdl --clean --workdir=build_vhdl
```

---

## 4. Quick Tips for Contributors

- Keep generated simulation outputs (`*.vvp`, `*.vcd`, `*.ghw`, `*.cf`, `build_vhdl/`) out of Git commits.
- Prefer **self-checking testbenches**:
  - In **Verilog**, check expected outputs and use `$display` / `$fatal` on mismatches.
  - In **VHDL**, use `assert <condition> report "<message>" severity error;` (or `severity failure;` to halt immediately on bugs).
- When testing a single unit, compile only that unit and its testbench so errors are fast to isolate.

