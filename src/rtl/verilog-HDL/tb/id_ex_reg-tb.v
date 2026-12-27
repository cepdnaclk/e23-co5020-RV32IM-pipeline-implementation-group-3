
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

        $display("Printing outputs before clock edge...");
        $display("pc_out: %h", pc_out);
        $display("sext_imm_out: %h", sext_imm_out);
        $display("rs1_val_out: %h", rs1_val_out);
        $display("rs2_val_out: %h", rs2_val_out);
        $display("rd_addr_out: %b", rd_addr_out);
        $display("funct3_out: %b", funct3_out);
        $display("reg_write_out: %b", reg_write_out);
        $display("ALUop_out: %b", ALUop_out);
        $display("ALUsrcA_out: %b", ALUsrcA_out);
        $display("ALUsrcB_out: %b", ALUsrcB_out);
        $display("WBsel_out: %b", WBsel_out);
        $display("MEMread_out: %b", MEMread_out);
        $display("MEMwrite_out: %b", MEMwrite_out);
        $display("Branch_out: %b", Branch_out);
        $display("Jump_out: %b", Jump_out);
        $display("Jalr_out: %b", Jalr_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out: %h", pc_out);
        $display("sext_imm_out: %h", sext_imm_out);
        $display("rs1_val_out: %h", rs1_val_out);
        $display("rs2_val_out: %h", rs2_val_out);
        $display("rd_addr_out: %b", rd_addr_out);
        $display("funct3_out: %b", funct3_out);
        $display("reg_write_out: %b", reg_write_out);
        $display("ALUop_out: %b", ALUop_out);
        $display("ALUsrcA_out: %b", ALUsrcA_out);
        $display("ALUsrcB_out: %b", ALUsrcB_out);
        $display("WBsel_out: %b", WBsel_out);
        $display("MEMread_out: %b", MEMread_out);
        $display("MEMwrite_out: %b", MEMwrite_out);
        $display("Branch_out: %b", Branch_out);
        $display("Jump_out: %b", Jump_out);
        $display("Jalr_out: %b", Jalr_out);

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

        #10;

        $display("Printing outputs after changing inputs...");
        $display("pc_out: %h", pc_out);
        $display("sext_imm_out: %h", sext_imm_out);
        $display("rs1_val_out: %h", rs1_val_out);
        $display("rs2_val_out: %h", rs2_val_out);
        $display("rd_addr_out: %b", rd_addr_out);
        $display("funct3_out: %b", funct3_out);
        $display("reg_write_out: %b", reg_write_out);
        $display("ALUop_out: %b", ALUop_out);
        $display("ALUsrcA_out: %b", ALUsrcA_out);
        $display("ALUsrcB_out: %b", ALUsrcB_out);
        $display("WBsel_out: %b", WBsel_out);
        $display("MEMread_out: %b", MEMread_out);
        $display("MEMwrite_out: %b", MEMwrite_out);
        $display("Branch_out: %b", Branch_out);
        $display("Jump_out: %b", Jump_out);
        $display("Jalr_out: %b", Jalr_out);

        $display("Testing completed.");

        $finish;


    end

    always #5 clk = ~clk;

endmodule