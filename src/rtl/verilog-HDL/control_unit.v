// List of all 45 instructions refering docs/instruction_support_matrix.md
//Instruction      | Type | Opcode | funct3 | funct7 | ALU opcode | imm_src | reg_write | alu_src_a | alu_src_b | wb_sel | mem_read | mem_write | branch | jump | jalr
//ADD              | R    | 0110011| 000    | 0000000  | 0         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SUB              | R    | 0110011| 000    | 0100000  | 1         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SLL              | R    | 0110011| 001    | 0000000  | 2         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SLT              | R    | 0110011| 010    | 0000000  | 3         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SLTU             | R    | 0110011| 011    | 0000000  | 4         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//XOR              | R    | 0110011| 100    | 0000000  | 5         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SRL              | R    | 0110011| 101    | 0000000  | 6         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//SRA              | R    | 0110011| 101    | 0100000  | 7         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//OR               | R    | 0110011| 110    | 0000000  | 8         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//AND              | R    | 0110011| 111    | 0000000  | 9         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//ADDI             | I    | 0010011| 000    | 0000000  | 0         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SLTI             | I    | 0010011| 010    | 0000000  | 3         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SLTIU            | I    | 0010011| 011    | 0000000  | 4         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//XORI             | I    | 0010011| 100    | 0000000  | 5         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SLLI             | I    | 0010011| 001    | 0000000  | 2         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SRLI             | I    | 0010011| 101    | 0000000  | 6         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SRAI             | I    | 0010011| 101    | 0100000  | 7         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//ORI              | I    | 0010011| 110    | 0000000  | 8         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//ANDI             | I    | 0010011| 111    | 0000000  | 9         | 01      | 1         | 00        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//LW               | I    | 0000011| 010    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//LB               | I    | 0000011| 000    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//LH               | I    | 0000011| 001    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//LBU              | I    | 0000011| 100    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//LHU              | I    | 0000011| 101    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 0
//SB               | S    | 0100011| 000    |          | 0         | 11      | 0         | 01        | 1         | 01     | 0        | 1         | 0      | 0    | 0
//SH               | S    | 0100011| 001    |          | 0         | 11      | 0         | 01        | 1         | 01     | 0        | 1         | 0      | 0    | 0
//SW               | S    | 0100011| 010    |          | 0         | 11      | 0         | 01        | 1         | 01     | 0        | 1         | 0      | 0    | 0
//BNE              | B    | 1100011| 001    |          | 10        | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//BEQ              | B    | 1100011| 000    |          | 0         | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//BLT              | B    | 1100011| 100    |          | 3         | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//BGE              | B    | 1100011| 101    |          | 7         | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//BLTU             | B    | 1100011| 110    |          | 4         | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//BGEU             | B    | 1100011| 111    |          | 5         | 11      | 0         | 00        | 0         | 01     | 0        | 0         | 1      | 0    | 0
//JALR             | I    | 1100111| 000    |          | 0         | 10      | 1         | 01        | 1         | 00     | 0        | 0         | 0      | 0    | 1
//JAL              | J    | 1101111|        |          | 0         | 10      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 1    | 0
//LUI              | I    | 0110111|        |          | 0         | 10      | 1         | 10        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//AUIPC            | I    | 0010111|        |          | 0         | 10      | 1         | 10        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//MUL              | R    | 0110011| 000    | 0000001  | 0         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//MULH             | R    | 0110011| 001    | 0000001  | 1         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//MULHU            | R    | 0110011| 011    | 0000001  | 3         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//MULHSU           | R    | 0110011| 010    | 0000001  | 2         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//DIV              | R    | 0110011| 100    | 0000001  | 4         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//DIVU             | R    | 0110011| 101    | 0000001  | 5         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//REM              | R    | 0110011| 110    | 0000001  | 6         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0
//REMU             | R    | 0110011| 111    | 0000001  | 7         | 00      | 1         | 00        | 0         | 00     | 0        | 0         | 0      | 0    | 0


module control_unit(
    input   wire    [6:0]   opcode,
    input   wire    [2:0]   funct3,
    input   wire    [6:0]   funct7,

    output  reg     [2:0]   imm_src,

    output  reg             reg_write,
    
    output  reg     [4:0]   alu_op,
    output  reg     [1:0]   alu_src_a,
    output  reg             alu_src_b,
    
    output  reg     [1:0]   wb_sel,
    output  reg             mem_read,
    output  reg             mem_write,
    
    output  reg             branch,
    output  reg             jump,
    output  reg             jalr
);



    // ALUOP generation
    always @(*) begin

        // Default Assignments
        imm_src = 3'b000;
        reg_write = 1'b0;
        alu_src_a = 2'b00;
        alu_src_b = 1'b0;
        wb_sel = 2'b00;
        mem_read = 1'b0;
        mem_write = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        jalr = 1'b0;

        case (opcode)

        // Register - Register ALU (OP, MUL, DIV, REM)
            7'b0110011: begin

                if (funct7 == 7'b0000000) begin

                    if (funct3 == 3'b000) begin                 // ADD
                        alu_op = 5'b00000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0;
                    
                    end
                    else if (funct3 == 3'b001) begin            // SLL
                        alu_op = 5'b00010;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b010) begin            // SLT
                        alu_op = 5'b00011;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b011) begin            // SLTU
                        alu_op = 5'b00100;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b100) begin            // XOR
                        alu_op = 5'b00101;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b101) begin            // SRL
                        alu_op = 5'b00110;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b110) begin            // OR
                        alu_op = 5'b01000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b111) begin            // AND
                        alu_op = 5'b01001;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                end

                else if (funct7 == 7'b0100000) begin
                    
                    else if (funct3 == 3'b000) begin            // SUB
                        alu_op = 5'b00000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                    
                    else if (funct3 == 3'b101) begin            // SRA
                        alu_op = 5'b00111;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end


                end

                else if (funct7 == 7'b0000001) begin
                    if (funct3 == 3'b000) begin                     // MUL
                        alu_op = 5'b10000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b001) begin                     // MULH
                        alu_op = 5'b10001;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b010) begin                     // MULHSU
                        alu_op = 5'b10010;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b011) begin                     // MULHU
                        alu_op = 5'b10011;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b100) begin                     // DIV
                        alu_op = 5'b10100;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b101) begin                     // DIVU
                        alu_op = 5'b10101;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b110) begin                     // REM
                        alu_op = 5'b10110;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b111) begin                     // REMU
                        alu_op = 5'b10111;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b0;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                end
                
            end

        // Register - Immediate ALU (IMM - OP)
            7'b0010011: begin
                if (funct7 == 7'b0000000) begin
                    if (funct3 == 3'b001) begin                         // SLLI
                        alu_op = 5'b00010;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b101) begin                    // SRLI
                        alu_op = 5'b00110;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                end

                else if (funct7 == 7'b0100000) begin
                    if (funct3 == 3'b101) begin                         // SRAI
                        alu_op = 5'b00110;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                end

                else if (funct7 == 7'b1111111) begin
                    if (funct3 == 3'b000) begin                             // ADDI
                        alu_op = 5'b00000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end 

                    else if (funct3 == 3'b010) begin                        // SLTI
                        alu_op = 5'b00011;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b011) begin                        // SLTIU
                        alu_op = 5'b00100;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b100) begin                        // XORI
                        alu_op = 5'b00101;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b110) begin                        // ORI
                        alu_op = 5'b01000;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end

                    else if (funct3 == 3'b111) begin                        // ANDI
                        alu_op = 5'b01001;
                        reg_write = 1'b1;
                        imm_src = 3'b000;
                        alu_src_a = 2'b00;
                        alu_src_b = 1'b1;
                        wb_sel = 2'b00;
                        mem_read = 1'b0;
                        mem_write = 1'b0;
                        branch = 1'b0;
                        jump = 1'b0;
                        jalr = 1'b0; 
                    end
                end
            end

        // Loads (LOAD)
            7'b0000011: begin
                if ((funct3 == 3'b000)|| (funct3 == 3'b001) ||(funct3 == 3'b010) ||(funct3 == 3'b100) ||(funct3 == 3'b101)) begin       // LB, LH, LW, LBU, LHU
                    alu_op = 5'b00000;
                    reg_write = 1'b1;
                    imm_src = 3'b000;
                    alu_src_a = 2'b00;
                    alu_src_b = 1'b1;
                    wb_sel = 2'b00;
                    mem_read = 1'b1;
                    mem_write = 1'b0;
                    branch = 1'b0;
                    jump = 1'b0;
                    jalr = 1'b0; 
                end 
            end

        // Stores (STORE)
            7'b0100011: begin
                if ((funct3 == 3'b000)|| (funct3 == 3'b001) ||(funct3 == 3'b010)) begin       // SB, SH, SW
                    alu_op = 5'b00000;
                    reg_write = 1'b0;
                    imm_src = 3'b001;
                    alu_src_a = 2'b00;
                    alu_src_b = 1'b1;
                    wb_sel = 2'b00;
                    mem_read = 1'b0;
                    mem_write = 1'b1;
                    branch = 1'b0;
                    jump = 1'b0;
                    jalr = 1'b0; 
                end 
            end

        // Conditional Branches (BRANCH)
            7'b1100011: begin
                
            end

        // J - type (JALR)
            7'b1100111: begin
                
            end

        // J - type (JAL)
            7'b1101111: begin
                
            end

        // Upper Immediates (LUI)
            7'b0110111: begin
                
            end

        // Upper Immediates (AUIPC)
            7'b0010111: begin
                
            end

                
        endcase
    end




endmodule