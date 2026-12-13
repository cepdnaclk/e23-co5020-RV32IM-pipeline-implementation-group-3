# RV32IM Instruction Support Matrix

> **Project:** e23-co5020-RV32IM-pipeline-implementation-group-3  
> **Phase:** Phase 2 — ISA & Encoding (Part 1, Activity 1)  
> **Scope:** **45 instructions total** (**37 RV32I** base integer + **8 RV32M** multiply/divide). (`ECALL`, `EBREAK`, and `FENCE` are excluded from the base table; `EBREAK` may optionally be wired as a simulation halt.)

## Instruction Summary (Types & Counts)

### By Functional Category

| Section | Category | ISA | Format(s) | Opcode (`[6:0]`) | Count | Instructions |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| 1 | Register-Register ALU (`OP`) | RV32I | `R` | `0110011` | 10 | `ADD`, `SUB`, `SLL`, `SLT`, `SLTU`, `XOR`, `SRL`, `SRA`, `OR`, `AND` |
| 2 | Register-Immediate ALU (`OP-IMM`) | RV32I | `I` | `0010011` | 9 | `ADDI`, `SLTI`, `SLTIU`, `XORI`, `ORI`, `ANDI`, `SLLI`, `SRLI`, `SRAI` |
| 3 | Loads (`LOAD`) | RV32I | `I` | `0000011` | 5 | `LB`, `LH`, `LW`, `LBU`, `LHU` |
| 4 | Stores (`STORE`) | RV32I | `S` | `0100011` | 3 | `SB`, `SH`, `SW` |
| 5 | Conditional Branches (`BRANCH`) | RV32I | `B` | `1100011` | 6 | `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU` |
| 6 | Upper Immediates & Jumps | RV32I | `U`, `J`, `I` | `0110111`, `0010111`, `1101111`, `1100111` | 4 | `LUI`, `AUIPC`, `JAL`, `JALR` |
| 7 | Multiply & Divide (`M`) | RV32M | `R` | `0110011` (`funct7=0000001`) | 8 | `MUL`, `MULH`, `MULHSU`, `MULHU`, `DIV`, `DIVU`, `REM`, `REMU` |
| — | **Total** | **RV32IM** | **6 Formats** | — | **45** | **37 RV32I + 8 RV32M** |

### By Encoding Format

| Format | Count | Breakdown |
| :---: | :---: | :--- |
| **R-type** | 18 | 10 `OP` (RV32I) + 8 `M`-extension (RV32M) |
| **I-type** | 15 | 9 `OP-IMM` + 5 `LOAD` + 1 `JALR` |
| **S-type** | 3 | 3 `STORE` (`SB`, `SH`, `SW`) |
| **B-type** | 6 | 6 `BRANCH` (`BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`) |
| **U-type** | 2 | `LUI`, `AUIPC` |
| **J-type** | 1 | `JAL` |
| **Total** | **45** | All 6 RV32IM instruction formats |

---

## Column Guide

- **Mnemonic**: Official RV32I instruction name.
- **Format**: `R`, `I`, `S`, `B`, `U`, or `J`.
- **Opcode (`[6:0]`)**: 7-bit binary opcode (`instr[6:0]`).
- **`funct3`**: 3-bit binary field (`instr[14:12]`), or `—` if unused.
- **`funct7`**: 7-bit binary field (`instr[31:25]`), or `—` if unused (note: `SLLI`/`SRLI`/`SRAI` use `instr[31:25]` to distinguish shift type).
- **Operation**: Architectural RTL semantics (use `sext(...)` for sign extension, `zext(...)` for zero extension).
- **`rs1` / `rs2` / `rd`**: `Yes` if read/written by the instruction, `No` otherwise.
- **Imm Format**: `None`, `I`, `S`, `B`, `U`, or `J`.
- **ALU Op**: Logical operation performed by the ALU (e.g., `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA`, `SLT`, `SLTU`, `PASS_B`, `CMP`).
- **Mem Op**: `None`, or `Read`/`Write` with size (`Byte`, `Half`, `Word`, signed/unsigned).
- **Branch / Jump**: `None`, `Cond Branch`, or `Uncond Jump`.
- **Active Stages**: Pipeline stages that do active work (`IF`, `ID`, `EX`, `MEM`, `WB`).

---

## 1. R-Type — Register-Register ALU (`OP`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `ADD` | R | `0110011` | `000` | `0000000` | `rd <- rs1 + rs2` | Yes | Yes | Yes | None | `ADD` | None | None | IF, ID, EX, WB |
| `SUB` | R | `0110011` | `000` | `0100000` | `rd <- rs1 - rs2` | Yes | Yes | Yes | None | `SUB` | None | None | IF, ID, EX, WB |
| `SLL` | R | `0110011` | `001` | `0000000` | `rd <- rs1 << rs2[4:0]` | Yes | Yes | Yes | None | `SLL` | None | None | IF, ID, EX, WB |
| `SLT` | R | `0110011` | `010` | `0000000` | `rd <- 1 if (signed(rs1) < signed(rs2)) else 0` | Yes | Yes | Yes | None | `SLT` | None | None | IF, ID, EX, WB |
| `SLTU` | R | `0110011` | `011` | `0000000` | `rd <- 1 if (unsigned(rs1) < unsigned(rs2)) else 0` | Yes | Yes | Yes | None | `SLTU` | None | None | IF, ID, EX, WB |
| `XOR` | R | `0110011` | `100` | `0000000` | `rd <- rs1 xor rs2` | Yes | Yes | Yes | None | `XOR` | None | None | IF, ID, EX, WB |
| `SRL` | R | `0110011` | `101` | `0000000` | `rd <- rs1 >> rs2[4:0]` (Logical) | Yes | Yes | Yes | None | `SRL` | None | None | IF, ID, EX, WB |
| `SRA` | R | `0110011` | `101` | `0100000` | `rd <- rs1 >>> rs2[4:0]` (Arithmetic, sign preserved) | Yes | Yes | Yes | None | `SRA` | None | None | IF, ID, EX, WB |
| `OR` | R | `0110011` | `110` | `0000000` | `rd <- rs1 or rs2` | Yes | Yes | Yes | None | `OR` | None | None | IF, ID, EX, WB |
| `AND` | R | `0110011` | `111` | `0000000` | `rd <- rs1 and rs2` | Yes | Yes | Yes | None | `AND` | None | None | IF, ID, EX, WB |

---

## 2. I-Type — Register-Immediate ALU (`OP-IMM`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `ADDI` | I | `0010011` | `000` | — | `rd <- rs1 + sext(imm)` | Yes | No | Yes | I | `ADD` | None | None | IF, ID, EX, WB |
| `SLTI` | I | `0010011` | `010` | — | `rd <- 1 if (signed(rs1) < signed(sext(imm))) else 0` | Yes | No | Yes | I | `SLT` | None | None | IF, ID, EX, WB |
| `SLTIU` | I | `0010011` | `011` | — | `rd <- 1 if (unsigned(rs1) < unsigned(sext(imm))) else 0` | Yes | No | Yes | I | `SLTU` | None | None | IF, ID, EX, WB |
| `XORI` | I | `0010011` | `100` | — | `rd <- rs1 xor sext(imm)` | Yes | No | Yes | I | `XOR` | None | None | IF, ID, EX, WB |
| `ORI` | I | `0010011` | `110` | — | `rd <- rs1 or sext(imm)` | Yes | No | Yes | I | `OR` | None | None | IF, ID, EX, WB |
| `ANDI` | I | `0010011` | `111` | — | `rd <- rs1 and sext(imm)` | Yes | No | Yes | I | `AND` | None | None | IF, ID, EX, WB |
| `SLLI` | I | `0010011` | `001` | `0000000` | `rd <- rs1 << shamt` (`shamt = instr[24:20]`) | Yes | No | Yes | I | `SLL` | None | None | IF, ID, EX, WB |
| `SRLI` | I | `0010011` | `101` | `0000000` | `rd <- rs1 >> shamt` (Logical, `shamt = instr[24:20]`) | Yes | No | Yes | I | `SRL` | None | None | IF, ID, EX, WB |
| `SRAI` | I | `0010011` | `101` | `0100000` | `rd <- rs1 >>> shamt` (Arithmetic, `shamt = instr[24:20]`) | Yes | No | Yes | I | `SRA` | None | None | IF, ID, EX, WB |

---

## 3. I-Type — Loads (`LOAD`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `LB` | I | `0000011` | `000` | — | `rd <- sext(Mem8[rs1 + sext(imm)])` | Yes | No | Yes | I | `ADD` (addr) | Read Byte (Signed) | None | IF, ID, EX, MEM, WB |
| `LH` | I | `0000011` | `001` | — | `rd <- sext(Mem16[rs1 + sext(imm)])` | Yes | No | Yes | I | `ADD` (addr) | Read Half (Signed) | None | IF, ID, EX, MEM, WB |
| `LW` | I | `0000011` | `010` | — | `rd <- Mem32[rs1 + sext(imm)]` | Yes | No | Yes | I | `ADD` (addr) | Read Word | None | IF, ID, EX, MEM, WB |
| `LBU` | I | `0000011` | `100` | — | `rd <- zext(Mem8[rs1 + sext(imm)])` | Yes | No | Yes | I | `ADD` (addr) | Read Byte (Unsigned) | None | IF, ID, EX, MEM, WB |
| `LHU` | I | `0000011` | `101` | — | `rd <- zext(Mem16[rs1 + sext(imm)])` | Yes | No | Yes | I | `ADD` (addr) | Read Half (Unsigned) | None | IF, ID, EX, MEM, WB |

---

## 4. S-Type — Stores (`STORE`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `SB` | S | `0100011` | `000` | — | `Mem8[rs1 + sext(imm)] <- rs2[7:0]` | Yes | Yes | No | S | `ADD` (addr) | Write Byte | None | IF, ID, EX, MEM |
| `SH` | S | `0100011` | `001` | — | `Mem16[rs1 + sext(imm)] <- rs2[15:0]` | Yes | Yes | No | S | `ADD` (addr) | Write Half | None | IF, ID, EX, MEM |
| `SW` | S | `0100011` | `010` | — | `Mem32[rs1 + sext(imm)] <- rs2` | Yes | Yes | No | S | `ADD` (addr) | Write Word | None | IF, ID, EX, MEM |

---

## 5. B-Type — Conditional Branches (`BRANCH`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `BEQ` | B | `1100011` | `000` | — | `if (rs1 == rs2) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |
| `BNE` | B | `1100011` | `001` | — | `if (rs1 != rs2) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |
| `BLT` | B | `1100011` | `100` | — | `if (signed(rs1) < signed(rs2)) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |
| `BGE` | B | `1100011` | `101` | — | `if (signed(rs1) >= signed(rs2)) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |
| `BLTU` | B | `1100011` | `110` | — | `if (unsigned(rs1) < unsigned(rs2)) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |
| `BGEU` | B | `1100011` | `111` | — | `if (unsigned(rs1) >= unsigned(rs2)) PC <- PC + sext(imm)` | Yes | Yes | No | B | `CMP/SUB` | None | Cond Branch | IF, ID, EX |

---

## 6. U-Type & J-Type — Upper Immediates and Jumps

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `LUI` | U | `0110111` | — | — | `rd <- imm[31:12] << 12` | No | No | Yes | U | `PASS_B` (or `0+imm`) | None | None | IF, ID, EX, WB |
| `AUIPC` | U | `0010111` | — | — | `rd <- PC + (imm[31:12] << 12)` | No | No | Yes | U | `ADD` (`PC+imm`) | None | None | IF, ID, EX, WB |
| `JAL` | J | `1101111` | — | — | `rd <- PC + 4; PC <- PC + sext(imm)` | No | No | Yes | J | `PC+imm` / `PC+4` | None | Uncond Jump | IF, ID, EX, WB |
| `JALR` | I | `1100111` | `000` | — | `rd <- PC + 4; PC <- (rs1 + sext(imm)) & ~1` | Yes | No | Yes | I | `ADD` (target) | None | Uncond Jump | IF, ID, EX, WB |

---

## 7. R-Type — Multiply & Divide (`RV32M`)

| Mnemonic | Format | Opcode (`[6:0]`) | `funct3` | `funct7` | Operation | `rs1` | `rs2` | `rd` | Imm Format | ALU Op | Mem Op | Branch / Jump | Active Stages |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `MUL` | R | `0110011` | `000` | `0000001` | `rd <- (rs1 * rs2)[31:0]` | Yes | Yes | Yes | None | `MUL` | None | None | IF, ID, EX, WB |
| `MULH` | R | `0110011` | `001` | `0000001` | `rd <- (signed(rs1) * signed(rs2))[63:32]` | Yes | Yes | Yes | None | `MULH` | None | None | IF, ID, EX, WB |
| `MULHSU` | R | `0110011` | `010` | `0000001` | `rd <- (signed(rs1) * unsigned(rs2))[63:32]` | Yes | Yes | Yes | None | `MULHSU` | None | None | IF, ID, EX, WB |
| `MULHU` | R | `0110011` | `011` | `0000001` | `rd <- (unsigned(rs1) * unsigned(rs2))[63:32]` | Yes | Yes | Yes | None | `MULHU` | None | None | IF, ID, EX, WB |
| `DIV` | R | `0110011` | `100` | `0000001` | `rd <- signed(rs1) / signed(rs2)` (`0 -> -1`, `ovf -> -2^31`) | Yes | Yes | Yes | None | `DIV` | None | None | IF, ID, EX, WB |
| `DIVU` | R | `0110011` | `101` | `0000001` | `rd <- unsigned(rs1) / unsigned(rs2)` (`0 -> 2^32 - 1`) | Yes | Yes | Yes | None | `DIVU` | None | None | IF, ID, EX, WB |
| `REM` | R | `0110011` | `110` | `0000001` | `rd <- signed(rs1) % signed(rs2)` (`0 -> rs1`, `ovf -> 0`) | Yes | Yes | Yes | None | `REM` | None | None | IF, ID, EX, WB |
| `REMU` | R | `0110011` | `111` | `0000001` | `rd <- unsigned(rs1) % unsigned(rs2)` (`0 -> rs1`) | Yes | Yes | Yes | None | `REMU` | None | None | IF, ID, EX, WB |

---

## 8. Design Notes & Open Questions

- **ALU Input-A Mux (`AUIPC` / `LUI`):** `AUIPC` computes `PC + U_imm` (ALU Input A = `PC`, Input B = `U_imm`), whereas `LUI` loads `U_imm` directly without adding `PC` (ALU Input A = `0` + `U_imm`, or `PASS_B`).

- **Immediate Bit Reconstruction Summary:**
  - `I-imm`: `sext(instr[31:20])`
  - `S-imm`: `sext(instr[31:25] & instr[11:7])`
  - `B-imm`: `sext(instr[31] & instr[7] & instr[30:25] & instr[11:8] & '0')`
  - `U-imm`: `instr[31:12] & "000000000000"` (`instr[31:12] << 12`)
  - `J-imm`: `sext(instr[31] & instr[19:12] & instr[20] & instr[30:21] & '0')`

- **System / Extensions (`EBREAK`, `ECALL`, `FENCE`, and `RV32M`):** The system must support integer multiplication and division (`RV32M`). We will implement and verify the 37 `RV32I` instructions first, then add the 8 `RV32M` instructions onto the `EX` stage.

