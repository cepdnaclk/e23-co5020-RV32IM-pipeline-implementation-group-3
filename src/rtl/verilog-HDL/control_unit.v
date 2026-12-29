// Reference table for all 45 RV32IM instructions (synced with docs/instruction_support_matrix.md and alu.v)
// Encodings: imm_src: 000=I, 001=S, 010=B, 011=U, 100=J | alu_src_a: 00=rs1, 01=PC, 10=0 | alu_src_b: 0=rs2, 1=imm | wb_sel: 00=ALU, 01=Mem, 10=PC+4
// Instruction | Type | Opcode  | funct3 | funct7  | alu_op | imm_src | reg_write | alu_src_a | alu_src_b | wb_sel | mem_read | mem_write | branch | jump | jalr
// ADD         | R    | 0110011 | 000    | 0000000 | 00000  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SUB         | R    | 0110011 | 000    | 0100000 | 00001  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SLL         | R    | 0110011 | 001    | 0000000 | 00010  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SLT         | R    | 0110011 | 010    | 0000000 | 00011  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SLTU        | R    | 0110011 | 011    | 0000000 | 00100  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// XOR         | R    | 0110011 | 100    | 0000000 | 00101  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SRL         | R    | 0110011 | 101    | 0000000 | 00110  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// SRA         | R    | 0110011 | 101    | 0100000 | 00111  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// OR          | R    | 0110011 | 110    | 0000000 | 01000  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// AND         | R    | 0110011 | 111    | 0000000 | 01001  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// ADDI        | I    | 0010011 | 000    | ------- | 00000  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// SLTI        | I    | 0010011 | 010    | ------- | 00011  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// SLTIU       | I    | 0010011 | 011    | ------- | 00100  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// XORI        | I    | 0010011 | 100    | ------- | 00101  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// SLLI        | I    | 0010011 | 001    | 0000000 | 00010  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// SRLI        | I    | 0010011 | 101    | 0000000 | 00110  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// SRAI        | I    | 0010011 | 101    | 0100000 | 00111  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// ORI         | I    | 0010011 | 110    | ------- | 01000  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// ANDI        | I    | 0010011 | 111    | ------- | 01001  | 000     | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// LB          | I    | 0000011 | 000    | ------- | 00000  | 000     | 1         | 00        | 1         | 01     | 1        | 0         | 0      | 0    | 0
// LH          | I    | 0000011 | 001    | ------- | 00000  | 000     | 1         | 00        | 1         | 01     | 1        | 0         | 0      | 0    | 0
// LW          | I    | 0000011 | 010    | ------- | 00000  | 000     | 1         | 00        | 1         | 01     | 1        | 0         | 0      | 0    | 0
// LBU         | I    | 0000011 | 100    | ------- | 00000  | 000     | 1         | 00        | 1         | 01     | 1        | 0         | 0      | 0    | 0
// LHU         | I    | 0000011 | 101    | ------- | 00000  | 000     | 1         | 00        | 1         | 01     | 1        | 0         | 0      | 0    | 0
// SB          | S    | 0100011 | 000    | ------- | 00000  | 001     | 0         | 00        | 1         | 00     | 0        | 1         | 0      | 0    | 0
// SH          | S    | 0100011 | 001    | ------- | 00000  | 001     | 0         | 00        | 1         | 00     | 0        | 1         | 0      | 0    | 0
// SW          | S    | 0100011 | 010    | ------- | 00000  | 001     | 0         | 00        | 1         | 00     | 0        | 1         | 0      | 0    | 0
// BEQ         | B    | 1100011 | 000    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// BNE         | B    | 1100011 | 001    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// BLT         | B    | 1100011 | 100    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// BGE         | B    | 1100011 | 101    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// BLTU        | B    | 1100011 | 110    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// BGEU        | B    | 1100011 | 111    | ------- | 00001* | 010     | 0         | 00        | 0         | 00     | 0        | 0         | 1      | 0    | 0
// JALR        | I    | 1100111 | 000    | ------- | 00000  | 000     | 1         | 00        | 1         | 10     | 0        | 0         | 0      | 1    | 1
// JAL         | J    | 1101111 | ---    | ------- | 00000* | 100     | 1         | 00        | 0         | 10     | 0        | 0         | 0      | 1    | 0
// LUI         | U    | 0110111 | ---    | ------- | 01010  | 011     | 1         | 10        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// AUIPC       | U    | 0010111 | ---    | ------- | 00000  | 011     | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
// MUL         | R    | 0110011 | 000    | 0000001 | 10000  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// MULH        | R    | 0110011 | 001    | 0000001 | 10001  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// MULHSU      | R    | 0110011 | 010    | 0000001 | 10010  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// MULHU       | R    | 0110011 | 011    | 0000001 | 10011  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// DIV         | R    | 0110011 | 100    | 0000001 | 10100  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// DIVU        | R    | 0110011 | 101    | 0000001 | 10101  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// REM         | R    | 0110011 | 110    | 0000001 | 10110  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// REMU        | R    | 0110011 | 111    | 0000001 | 10111  | 000     | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
// (* = alu_op value is unused by the instruction; branch_comp evaluates branches directly, JAL target uses JumpAddr Adder)

`timescale 1ns/1ps

module control_unit(
    input   wire    [6:0]   opcode,    // instr[6:0]   — primary instruction opcode
    input   wire    [2:0]   funct3,    // instr[14:12] — operation / width / branch type selector
    input   wire    [6:0]   funct7,    // instr[31:25] — distinguishes SUB/SRA/RV32M (and SRLI/SRAI)

    output  reg     [2:0]   imm_src,   // ImmGen format select: 000=I, 001=S, 010=B, 011=U, 100=J

    output  reg             reg_write, // WB: enables writing rd in Register File
    
    output  reg     [4:0]   alu_op,    // EX: ALU operation code (matches alu.v)
    output  reg     [1:0]   alu_src_a, // EX: ALU input A mux: 00=rs1_val, 01=PC, 10=32'd0
    output  reg             alu_src_b, // EX: ALU input B mux: 0=rs2_val, 1=Sext_imm

    output  reg     [1:0]   wb_sel,    // WB: write-back mux: 00=ALUres, 01=MemVal, 10=PC+4
    output  reg             mem_read,  // MEM: enables load read in LSU
    output  reg             mem_write, // MEM: enables store write (gates we[3:0]) in LSU
    
    output  reg             branch,    // EX: enables conditional branch check in Branch/Jump Unit
    output  reg             jump,      // EX: forces unconditional jump (PCsrc_sel = 1)
    output  reg             jalr       // EX: TargetAddrMux select: 0=PC+imm, 1=(rs1+imm)&~1
);


    // Main combinational control & ALU opcode decoding
    always @(*) begin

        // Safe NOP defaults (prevents inferred latches and makes unknown opcodes harmless)
        imm_src     = 3'b000;   // default I-type

        reg_write   = 1'b0;     // do not write Register File

        alu_op      = 5'b00000; // default ADD
        alu_src_a   = 2'b00;    // default rs1_val
        alu_src_b   = 1'b0;     // default rs2_val

        wb_sel      = 2'b00;    // default ALUres

        mem_read    = 1'b0;     // no memory read
        mem_write   = 1'b0;     // no memory write

        branch      = 1'b0;     // not a branch
        jump        = 1'b0;     // not a jump
        jalr        = 1'b0;     // default TargetAddr = PC + imm

        case (opcode)

        // R-type Register-Register ALU (RV32I OP + RV32M MUL/DIV/REM)
            7'b0110011: begin

                if (funct7 == 7'b0000000) begin     // RV32I base R-type group
                    reg_write = 1'b1;   // write ALU result to rd (alu_src_a=rs1, alu_src_b=rs2, wb_sel=ALUres)

                    if      (funct3 == 3'b000)  alu_op = 5'b00000;  // ADD
                    else if (funct3 == 3'b001)  alu_op = 5'b00010;  // SLL
                    else if (funct3 == 3'b010)  alu_op = 5'b00011;  // SLT
                    else if (funct3 == 3'b011)  alu_op = 5'b00100;  // SLTU
                    else if (funct3 == 3'b100)  alu_op = 5'b00101;  // XOR
                    else if (funct3 == 3'b101)  alu_op = 5'b00110;  // SRL
                    else if (funct3 == 3'b110)  alu_op = 5'b01000;  // OR
                    else if (funct3 == 3'b111)  alu_op = 5'b01001;  // AND
                end

                else if (funct7 == 7'b0100000) begin // RV32I alternate R-type group                   
                    if (funct3 == 3'b000) begin 
                        alu_op = 5'b00001;  // SUB
                        reg_write = 1'b1;   // write ALU result to rd (alu_src_a=rs1, alu_src_b=rs2, wb_sel=ALUres)
                    end

                    else if (funct3 == 3'b101) begin
                        alu_op = 5'b00111;  // SRA
                        reg_write = 1'b1;   // write ALU result to rd (alu_src_a=rs1, alu_src_b=rs2, wb_sel=ALUres)
                    end
                end

                else if (funct7 == 7'b0000001) begin // RV32M multiply/divide/remainder group

                    reg_write = 1'b1;   // write ALU result to rd (alu_src_a=rs1, alu_src_b=rs2, wb_sel=ALUres)

                    if      (funct3 == 3'b000)  alu_op = 5'b10000;  // MUL
                    else if (funct3 == 3'b001)  alu_op = 5'b10001;  // MULH
                    else if (funct3 == 3'b010)  alu_op = 5'b10010;  // MULHSU
                    else if (funct3 == 3'b011)  alu_op = 5'b10011;  // MULHU
                    else if (funct3 == 3'b100)  alu_op = 5'b10100;  // DIV
                    else if (funct3 == 3'b101)  alu_op = 5'b10101;  // DIVU
                    else if (funct3 == 3'b110)  alu_op = 5'b10110;  // REM
                    else if (funct3 == 3'b111)  alu_op = 5'b10111;  // REMU
                end  
            end

        // I-type Register-Immediate ALU (OP-IMM)
        // NOTE: Do NOT check funct7 for non-shift ops — instr[31:25] holds immediate bits!
            7'b0010011: begin

                if ((funct3 == 3'b000) || (funct3 == 3'b010) || (funct3 == 3'b011) || (funct3 == 3'b100) || (funct3 == 3'b110) || (funct3 == 3'b111)) begin
                    reg_write = 1'b1;   // write ALU result to rd (imm_src=I, alu_src_a=rs1, wb_sel=ALUres)
                    alu_src_b = 1'b1;   // operand B = sign-extended I-type immediate

                    if      (funct3 == 3'b000)  alu_op = 5'b00000;  // ADDI
                    else if (funct3 == 3'b010)  alu_op = 5'b00011;  // SLTI
                    else if (funct3 == 3'b011)  alu_op = 5'b00100;  // SLTIU
                    else if (funct3 == 3'b100)  alu_op = 5'b00101;  // XORI
                    else if (funct3 == 3'b110)  alu_op = 5'b01000;  // ORI
                    else if (funct3 == 3'b111)  alu_op = 5'b01001;  // ANDI
                end

                // Shift-immediates use instr[24:20] as shamt and funct7 to distinguish shift type
                if ((funct7 == 7'b0000000) || (funct7 == 7'b0100000)) begin

                    if ((funct3 == 3'b001) && (funct7 == 7'b0000000)) begin
                        alu_op = 5'b00010;  // SLLI
                        reg_write  = 1'b1;
                        alu_src_b  = 1'b1;
                    end

                    else if ((funct3 == 3'b101) && (funct7 == 7'b0000000)) begin
                        alu_op = 5'b00110;  // SRLI
                        reg_write  = 1'b1;
                        alu_src_b  = 1'b1;
                    end

                    else if ((funct3 == 3'b101) && (funct7 == 7'b0100000)) begin
                        alu_op = 5'b00111;  // SRAI
                        reg_write  = 1'b1;
                        alu_src_b  = 1'b1;
                    end
                end
            end

        // I-type Loads (LOAD): rd <- Mem[rs1 + sext(imm)]
            7'b0000011: begin

                // Valid load widths: LB(000), LH(001), LW(010), LBU(100), LHU(101)
                // (Width & sign/zero-extension are handled by LoadFormatter using funct3)
                if ((funct3 == 3'b000) || (funct3 == 3'b001) || (funct3 == 3'b010) || (funct3 == 3'b100) || (funct3 == 3'b101)) begin
                    alu_op = 5'b00000;  // ADD -> eff_addr = rs1 + imm
                    reg_write = 1'b1;   // write loaded (formatted) data to rd
                    imm_src   = 3'b000; // I-type immediate offset
                    alu_src_b = 1'b1;   // operand B = imm (effective address calculation)
                    mem_read  = 1'b1;   // enable read in Load Store Unit
                    wb_sel    = 2'b01;  // write-back mux selects MemVal (from LoadFormatter)
                end 
            end

        // S-type Stores (STORE): Mem[rs1 + sext(imm)] <- rs2
            7'b0100011: begin
                // Valid store widths: SB(000), SH(001), SW(010)
                // (Byte-enable strobes we[3:0] are generated by LSU using funct3 & eff_addr[1:0])
                if ((funct3 == 3'b000) || (funct3 == 3'b001) || (funct3 == 3'b010)) begin
                    alu_op    = 5'b00000; // ADD -> eff_addr = rs1 + imm
                    imm_src   = 3'b001;   // S-type immediate offset
                    alu_src_b = 1'b1;     // operand B = imm (rs2_val bypasses mux into EX/MEM)
                    mem_write = 1'b1;     // enable write in LSU (reg_write stays 0)
                end
            end

        // B-type Conditional Branches (BRANCH): if cond(rs1, rs2) then PC <- PC + sext(imm)
            7'b1100011: begin

               if ((funct3 == 3'b000) || (funct3 == 3'b001) || (funct3 == 3'b100) || (funct3 == 3'b101) || (funct3 == 3'b110) || (funct3 == 3'b111)) begin
                    alu_op  = 5'b00001; // SUB (unused when branch_comp compares rs1_val & rs2_val directly)
                    imm_src = 3'b010;   // B-type immediate offset (bit 0 implicit '0')
                    branch  = 1'b1;     // enables branch evaluation in Branch/Jump Unit (reg_write stays 0)
                end
            end

        // I-type (JALR): rd <- PC + 4; PC <- (rs1 + sext(imm)) & ~1
            7'b1100111: begin
                if (funct3 == 3'b000) begin
                    imm_src   = 3'b000;   // I-type immediate offset
                    alu_src_a = 2'b00;    // rs1_val
                    alu_src_b = 1'b1;     // imm
                    alu_op    = 5'b00000; // ADD -> computes rs1 + imm (bit 0 cleared at TargetAddrMux)
                    reg_write = 1'b1;     // save return address (PC + 4) to rd
                    wb_sel    = 2'b10;    // write-back mux selects PC + 4
                    jump      = 1'b1;     // force PCsrc_sel = 1
                    jalr      = 1'b1;     // TargetAddrMux selects ALUres & ~1 instead of PC + imm
                end                
            end
        
        // J-type (JAL): rd <- PC + 4; PC <- PC + sext(imm)
            7'b1101111: begin
                imm_src   = 3'b100;     // J-type immediate offset (bit 0 implicit '0')
                reg_write = 1'b1;       // save return address (PC + 4) to rd
                wb_sel    = 2'b10;      // write-back mux selects PC + 4
                jump      = 1'b1;       // force PCsrc_sel = 1; jalr stays 0 -> picks PC + imm
            end

        // U-type Upper Immediate (LUI): rd <- imm[31:12] << 12
            7'b0110111: begin
                imm_src   = 3'b011;     // U-type immediate ({instr[31:12], 12'b0})
                alu_src_a = 2'b10;      // 32'd0
                alu_src_b = 1'b1;       // U-type immediate
                alu_op    = 5'b01010;   // PASS_B -> outputs imm directly (0 + imm gives same result)
                reg_write = 1'b1;       // write U-type immediate to rd
                wb_sel    = 2'b00;      // write-back mux selects ALUres
            end

        // U-type Upper Immediate (AUIPC): rd <- PC + (imm[31:12] << 12)
            7'b0010111: begin
                imm_src   = 3'b011;     // U-type immediate ({instr[31:12], 12'b0})
                alu_src_a = 2'b01;      // PC
                alu_src_b = 1'b1;       // U-type immediate
                alu_op    = 5'b00000;   // ADD -> computes PC + U_imm
                reg_write = 1'b1;       // write result to rd
                wb_sel    = 2'b00;      // write-back mux selects ALUres
            end

        endcase
    end


endmodule