`timescale 1ns/1ps

// Self-checking testbench for RV32IM Main Control Unit
module control_unit_tb;

    // Inputs driven by testbench
    reg  [6:0] opcode;
    reg  [2:0] funct3;
    reg  [6:0] funct7;

    // Outputs observed from DUT
    wire [2:0] imm_src;
    wire       reg_write;
    wire [4:0] alu_op;
    wire [1:0] alu_src_a;
    wire       alu_src_b;
    wire [1:0] wb_sel;
    wire       mem_read;
    wire       mem_write;
    wire       branch;
    wire       jump;
    wire       jalr;

    // Instantiate DUT
    control_unit dut (
        .opcode    (opcode),
        .funct3    (funct3),
        .funct7    (funct7),
        .imm_src   (imm_src),
        .reg_write (reg_write),
        .alu_op    (alu_op),
        .alu_src_a (alu_src_a),
        .alu_src_b (alu_src_b),
        .wb_sel    (wb_sel),
        .mem_read  (mem_read),
        .mem_write (mem_write),
        .branch    (branch),
        .jump      (jump),
        .jalr      (jalr)
    );

    integer pass_count = 0;
    integer fail_count = 0;

    // Full-output comparison helper (=== also catches x/z mismatches)
    task check;
        input [6:0]      in_opcode;
        input [2:0]      in_funct3;
        input [6:0]      in_funct7;
        input [2:0]      exp_imm_src;
        input            exp_reg_write;
        input [4:0]      exp_alu_op;
        input [1:0]      exp_alu_src_a;
        input            exp_alu_src_b;
        input [1:0]      exp_wb_sel;
        input            exp_mem_read;
        input            exp_mem_write;
        input            exp_branch;
        input            exp_jump;
        input            exp_jalr;
        input [8*20-1:0] name;
        begin
            opcode = in_opcode;
            funct3 = in_funct3;
            funct7 = in_funct7;
            #1; // let combinational logic settle

            if (imm_src   === exp_imm_src   &&
                reg_write === exp_reg_write &&
                alu_op    === exp_alu_op    &&
                alu_src_a === exp_alu_src_a &&
                alu_src_b === exp_alu_src_b &&
                wb_sel    === exp_wb_sel    &&
                mem_read  === exp_mem_read  &&
                mem_write === exp_mem_write &&
                branch    === exp_branch    &&
                jump      === exp_jump      &&
                jalr      === exp_jalr) begin
                pass_count = pass_count + 1;
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL [%0s]: opc=%b f3=%b f7=%b", name, in_opcode, in_funct3, in_funct7);
                $display("  got: imm=%b rw=%b op=%b a=%b b=%b wb=%b mr=%b mw=%b br=%b j=%b jr=%b",
                         imm_src, reg_write, alu_op, alu_src_a, alu_src_b, wb_sel, mem_read, mem_write, branch, jump, jalr);
                $display("  exp: imm=%b rw=%b op=%b a=%b b=%b wb=%b mr=%b mw=%b br=%b j=%b jr=%b",
                         exp_imm_src, exp_reg_write, exp_alu_op, exp_alu_src_a, exp_alu_src_b, exp_wb_sel, exp_mem_read, exp_mem_write, exp_branch, exp_jump, exp_jalr);
            end
        end
    endtask

    initial begin
        // Record waveforms for GTKWave (run vvp from repository root)
        $dumpfile("src/rtl/verilog-HDL/waveforms/control_unit-tb.vcd");
        $dumpvars(0, control_unit_tb);

        opcode = 7'b0;
        funct3 = 3'b0;
        funct7 = 7'b0;
        #1;

        // =====================================================================
        // 1. R-type RV32I ALU (opcode 0110011) — 10 instructions
        //    imm_src=000 rw=1 src_a=00 src_b=0 wb=00 mr=0 mw=0 br=0 j=0 jr=0
        // =====================================================================
        check(7'b0110011, 3'b000, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_ADD");
        check(7'b0110011, 3'b000, 7'b0100000, 3'b000, 1'b1, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SUB");
        check(7'b0110011, 3'b001, 7'b0000000, 3'b000, 1'b1, 5'b00010, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SLL");
        check(7'b0110011, 3'b010, 7'b0000000, 3'b000, 1'b1, 5'b00011, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SLT");
        check(7'b0110011, 3'b011, 7'b0000000, 3'b000, 1'b1, 5'b00100, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SLTU");
        check(7'b0110011, 3'b100, 7'b0000000, 3'b000, 1'b1, 5'b00101, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_XOR");
        check(7'b0110011, 3'b101, 7'b0000000, 3'b000, 1'b1, 5'b00110, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SRL");
        check(7'b0110011, 3'b101, 7'b0100000, 3'b000, 1'b1, 5'b00111, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_SRA");
        check(7'b0110011, 3'b110, 7'b0000000, 3'b000, 1'b1, 5'b01000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_OR");
        check(7'b0110011, 3'b111, 7'b0000000, 3'b000, 1'b1, 5'b01001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "R_AND");

        // =====================================================================
        // 2. R-type RV32M (opcode 0110011, funct7 0000001) — 8 instructions
        // =====================================================================
        check(7'b0110011, 3'b000, 7'b0000001, 3'b000, 1'b1, 5'b10000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_MUL");
        check(7'b0110011, 3'b001, 7'b0000001, 3'b000, 1'b1, 5'b10001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_MULH");
        check(7'b0110011, 3'b010, 7'b0000001, 3'b000, 1'b1, 5'b10010, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_MULHSU");
        check(7'b0110011, 3'b011, 7'b0000001, 3'b000, 1'b1, 5'b10011, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_MULHU");
        check(7'b0110011, 3'b100, 7'b0000001, 3'b000, 1'b1, 5'b10100, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_DIV");
        check(7'b0110011, 3'b101, 7'b0000001, 3'b000, 1'b1, 5'b10101, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_DIVU");
        check(7'b0110011, 3'b110, 7'b0000001, 3'b000, 1'b1, 5'b10110, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_REM");
        check(7'b0110011, 3'b111, 7'b0000001, 3'b000, 1'b1, 5'b10111, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "M_REMU");

        // =====================================================================
        // 3. I-type OP-IMM (opcode 0010011) — 9 instructions + NOP
        //    imm_src=000 rw=1 src_a=00 src_b=1 wb=00 mr=0 mw=0 br=0 j=0 jr=0
        // =====================================================================
        check(7'b0010011, 3'b000, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_ADDI_NOP");
        check(7'b0010011, 3'b010, 7'b0000000, 3'b000, 1'b1, 5'b00011, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_SLTI");
        check(7'b0010011, 3'b011, 7'b0000000, 3'b000, 1'b1, 5'b00100, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_SLTIU");
        check(7'b0010011, 3'b100, 7'b0000000, 3'b000, 1'b1, 5'b00101, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_XORI");
        check(7'b0010011, 3'b110, 7'b0000000, 3'b000, 1'b1, 5'b01000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_ORI");
        check(7'b0010011, 3'b111, 7'b0000000, 3'b000, 1'b1, 5'b01001, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_ANDI");
        check(7'b0010011, 3'b001, 7'b0000000, 3'b000, 1'b1, 5'b00010, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_SLLI");
        check(7'b0010011, 3'b101, 7'b0000000, 3'b000, 1'b1, 5'b00110, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_SRLI");
        check(7'b0010011, 3'b101, 7'b0100000, 3'b000, 1'b1, 5'b00111, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "I_SRAI");

        // =====================================================================
        // 4. I-type LOAD (opcode 0000011) — 5 instructions
        //    imm_src=000 rw=1 src_a=00 src_b=1 alu=ADD wb=01 mr=1 mw=0 br=0 j=0 jr=0
        // =====================================================================
        check(7'b0000011, 3'b000, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "L_LB");
        check(7'b0000011, 3'b001, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "L_LH");
        check(7'b0000011, 3'b010, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "L_LW");
        check(7'b0000011, 3'b100, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "L_LBU");
        check(7'b0000011, 3'b101, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "L_LHU");

        // =====================================================================
        // 5. S-type STORE (opcode 0100011) — 3 instructions
        //    imm_src=001 rw=0 src_a=00 src_b=1 alu=ADD wb=00 mr=0 mw=1 br=0 j=0 jr=0
        // =====================================================================
        check(7'b0100011, 3'b000, 7'b0000000, 3'b001, 1'b0, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, "S_SB");
        check(7'b0100011, 3'b001, 7'b0000000, 3'b001, 1'b0, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, "S_SH");
        check(7'b0100011, 3'b010, 7'b0000000, 3'b001, 1'b0, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, "S_SW");

        // =====================================================================
        // 6. B-type BRANCH (opcode 1100011) — 6 instructions
        //    imm_src=010 rw=0 src_a=00 src_b=0 alu=00001(unused) wb=00 mr=0 mw=0 br=1 j=0 jr=0
        // =====================================================================
        check(7'b1100011, 3'b000, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BEQ");
        check(7'b1100011, 3'b001, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BNE");
        check(7'b1100011, 3'b100, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BLT");
        check(7'b1100011, 3'b101, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BGE");
        check(7'b1100011, 3'b110, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BLTU");
        check(7'b1100011, 3'b111, 7'b0000000, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "B_BGEU");

        // =====================================================================
        // 7. JALR, JAL, LUI, AUIPC — 4 instructions
        // =====================================================================
        check(7'b1100111, 3'b000, 7'b0000000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b10, 1'b0, 1'b0, 1'b0, 1'b1, 1'b1, "I_JALR");
        check(7'b1101111, 3'b000, 7'b0000000, 3'b100, 1'b1, 5'b00000, 2'b00, 1'b0, 2'b10, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0, "J_JAL");
        check(7'b0110111, 3'b000, 7'b0000000, 3'b011, 1'b1, 5'b01010, 2'b10, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "U_LUI");
        check(7'b0010111, 3'b000, 7'b0000000, 3'b011, 1'b1, 5'b00000, 2'b01, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "U_AUIPC");

        // =====================================================================
        // 8. HARD CASE: Non-zero upper immediate bits (funct7) MUST be ignored
        //    on non-shift OP-IMM, LOAD, STORE, BRANCH, JALR, JAL, LUI, AUIPC
        // =====================================================================
        // Catches classic bug where ADDI -1 (funct7[5]=1) is mis-decoded as SUB
        check(7'b0010011, 3'b000, 7'b0100000, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_ADDI_f7_010");
        check(7'b0010011, 3'b000, 7'b0000001, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_ADDI_f7_MUL");
        check(7'b0010011, 3'b000, 7'b1111111, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_ADDI_neg1");
        check(7'b0010011, 3'b010, 7'b1111111, 3'b000, 1'b1, 5'b00011, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_SLTI_neg");
        check(7'b0010011, 3'b011, 7'b1111111, 3'b000, 1'b1, 5'b00100, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_SLTIU_neg");
        check(7'b0010011, 3'b100, 7'b1010101, 3'b000, 1'b1, 5'b00101, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_XORI_f7");
        check(7'b0010011, 3'b110, 7'b1111111, 3'b000, 1'b1, 5'b01000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_ORI_neg");
        check(7'b0010011, 3'b111, 7'b0100001, 3'b000, 1'b1, 5'b01001, 2'b00, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_ANDI_f7");

        // Negative offsets on LOAD, STORE, BRANCH, JALR
        check(7'b0000011, 3'b010, 7'b1111111, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b01, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_LW_neg_off");
        check(7'b0100011, 3'b010, 7'b1111111, 3'b001, 1'b0, 5'b00000, 2'b00, 1'b1, 2'b00, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, "EDGE_SW_neg_off");
        check(7'b1100011, 3'b000, 7'b1111111, 3'b010, 1'b0, 5'b00001, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, "EDGE_BEQ_back");
        check(7'b1100111, 3'b000, 7'b1111111, 3'b000, 1'b1, 5'b00000, 2'b00, 1'b1, 2'b10, 1'b0, 1'b0, 1'b0, 1'b1, 1'b1, "EDGE_JALR_neg_off");

        // Random funct3 & funct7 bits (part of immediate) on JAL, LUI, AUIPC
        check(7'b1101111, 3'b111, 7'b1010101, 3'b100, 1'b1, 5'b00000, 2'b00, 1'b0, 2'b10, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0, "EDGE_JAL_imm_bits");
        check(7'b0110111, 3'b101, 7'b1111111, 3'b011, 1'b1, 5'b01010, 2'b10, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_LUI_imm_bits");
        check(7'b0010111, 3'b011, 7'b0101010, 3'b011, 1'b1, 5'b00000, 2'b01, 1'b1, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "EDGE_AUIPC_imm_bits");

        // =====================================================================
        // 9. Illegal / Unknown / Unsupported opcodes -> safe NOP defaults
        //    (no reg_write, no mem_read, no mem_write, no branch, no jump, no jalr)
        // =====================================================================
        check(7'b0000000, 3'b000, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "ILL_ALL_ZERO");
        check(7'b1111111, 3'b111, 7'b1111111, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "ILL_ALL_ONES");
        check(7'b0001111, 3'b000, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "UNIMP_FENCE");
        check(7'b1110011, 3'b000, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "UNIMP_ECALL");
        check(7'b1110011, 3'b000, 7'b0000001, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "UNIMP_EBREAK");

        // =====================================================================
        // 10. Invalid funct3 / funct7 encodings inside valid opcodes
        //     (checks whether decoder leaks unintended write/read enables!)
        // =====================================================================
        check(7'b0100011, 3'b011, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_STORE_f3_011");
        check(7'b1100111, 3'b001, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_JALR_f3_001");
        check(7'b0000011, 3'b011, 7'b0000000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_LOAD_f3_011");
        check(7'b0110011, 3'b000, 7'b0000010, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_OP_f7_010");
        check(7'b0110011, 3'b001, 7'b0100000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_OP_SLL_f7");
        check(7'b0010011, 3'b001, 7'b0100000, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_SLLI_f7");
        check(7'b0010011, 3'b101, 7'b0000001, 3'b000, 1'b0, 5'b00000, 2'b00, 1'b0, 2'b00, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, "INV_SRLI_f7");

        // Final summary
        $display("----------------------------------------");
        $display("PASSED: %0d | FAILED: %0d", pass_count, fail_count);
        $display("----------------------------------------");

        $finish;
    end

endmodule

