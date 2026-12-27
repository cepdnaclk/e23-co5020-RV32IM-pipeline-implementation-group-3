
// Testbench for id_ex_reg module

module id_ex_reg_tb;
    reg clk;
    reg [31:0] pc_in, sext_imm_in, rs1_val_in, rs2_val_in;
    reg [4:0] rd_addr_in, ALUop_in;
    reg [2:0] funct3_in;
    reg reg_write_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in;

    wire [31:0] pc_out, sext_imm_out, rs1_val_out, rs2_val_out;
    wire [4:0] rd_addr_out, ALUop_out;
    wire [2:0] funct3_out;
    wire reg_write_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out;

    id_ex_reg test_id_ex_reg (
        clk,
        pc_in,
        sext_imm_in,
        rs1_val_in,
        rs2_val_in,
        rd_addr_in,
        funct3_in,
        reg_write_in,
        ALUop_in,
        ALUsrcA_in,
        ALUsrcB_in,
        WBsel_in,
        MEMread_in,
        MEMwrite_in,
        Branch_in,
        Jump_in,
        Jalr_in,
        pc_out,
        sext_imm_out,
        rs1_val_out,
        rs2_val_out,
        rd_addr_out,
        funct3_out,
        reg_write_out,
        ALUop_out,
        ALUsrcA_out,
        ALUsrcB_out,
        WBsel_out,
        MEMread_out,
        MEMwrite_out,
        Branch_out,
        Jump_out,
        Jalr_out
    );

    initial begin
        
        $display("Starting testbench...");
        $display("Initializing inputs...");
        clk = 0;
        pc_in = 32'h00000000;
        sext_imm_in = 32'h00000000;
        rs1_val_in = 32'h00000000;
        rs2_val_in = 32'h00000000;
        rd_addr_in = 5'b00000;
        funct3_in = 3'b000;
        reg_write_in = 0;
        ALUop_in = 5'b00000;
        ALUsrcA_in = 0;
        ALUsrcB_in = 0;
        WBsel_in = 0;
        MEMread_in = 0;
        MEMwrite_in = 0;
        Branch_in = 0;
        Jump_in = 0;
        Jalr_in = 0;
    
        $display("Inputs initialized.");
        $display("pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        $display("Changing inputs...");
        pc_in = 32'h11111111;
        sext_imm_in = 32'h11111111;
        rs1_val_in = 32'h11111111;
        rs2_val_in = 32'h11111111;
        rd_addr_in = 5'b11111;
        funct3_in = 3'b011;
        reg_write_in = 1;
        ALUop_in = 5'b01110;
        ALUsrcA_in = 1;
        ALUsrcB_in = 1;
        WBsel_in = 1;
        MEMread_in = 1;
        MEMwrite_in = 1;
        Branch_in = 1;
        Jump_in = 1;
        Jalr_in = 1;

        $display("Inputs changed.");
        $display("pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);


        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b", pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        $display("Testing completed.");

        $finish;


    end

    always #5 clk = ~clk;

endmodule