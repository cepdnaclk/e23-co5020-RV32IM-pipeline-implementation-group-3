// Testbench for id_ex_reg module

module id_ex_reg_tb;

    // Clock
    reg         clk;
    reg         rst;

    // Inputs
    reg     [31:0]  pc_in;
    reg     [31:0]  sext_imm_in;
    reg     [31:0]  rs1_val_in;
    reg     [31:0]  rs2_val_in;
    reg     [4:0]   rd_addr_in;
    reg     [2:0]   funct3_in;
    reg             reg_write_in;
    reg     [4:0]   ALUop_in;
    reg             ALUsrcA_in;
    reg             ALUsrcB_in;
    reg             WBsel_in;
    reg             MEMread_in;
    reg             MEMwrite_in;
    reg             Branch_in;
    reg             Jump_in;
    reg             Jalr_in;

    // Outputs
    wire    [31:0]  pc_out;
    wire    [31:0]  sext_imm_out;
    wire    [31:0]  rs1_val_out;
    wire    [31:0]  rs2_val_out;
    wire    [4:0]   rd_addr_out;
    wire    [2:0]   funct3_out;
    wire            reg_write_out;
    wire    [4:0]   ALUop_out;
    wire            ALUsrcA_out;
    wire            ALUsrcB_out;
    wire            WBsel_out;
    wire            MEMread_out;
    wire            MEMwrite_out;
    wire            Branch_out;
    wire            Jump_out;
    wire            Jalr_out;

    id_ex_reg test_id_ex_reg (
        .clk           (clk),
        .rst           (rst),
        .pc_in         (pc_in),
        .sext_imm_in   (sext_imm_in),
        .rs1_val_in    (rs1_val_in),
        .rs2_val_in    (rs2_val_in),
        .rd_addr_in    (rd_addr_in),
        .funct3_in     (funct3_in),
        .reg_write_in  (reg_write_in),
        .ALUop_in      (ALUop_in),
        .ALUsrcA_in    (ALUsrcA_in),
        .ALUsrcB_in    (ALUsrcB_in),
        .WBsel_in      (WBsel_in),
        .MEMread_in    (MEMread_in),
        .MEMwrite_in   (MEMwrite_in),
        .Branch_in     (Branch_in),
        .Jump_in       (Jump_in),
        .Jalr_in       (Jalr_in),
        .pc_out        (pc_out),
        .sext_imm_out  (sext_imm_out),
        .rs1_val_out   (rs1_val_out),
        .rs2_val_out   (rs2_val_out),
        .rd_addr_out   (rd_addr_out),
        .funct3_out    (funct3_out),
        .reg_write_out (reg_write_out),
        .ALUop_out     (ALUop_out),
        .ALUsrcA_out   (ALUsrcA_out),
        .ALUsrcB_out   (ALUsrcB_out),
        .WBsel_out     (WBsel_out),
        .MEMread_out   (MEMread_out),
        .MEMwrite_out  (MEMwrite_out),
        .Branch_out    (Branch_out),
        .Jump_out      (Jump_out),
        .Jalr_out      (Jalr_out)
    );

    initial begin
        $display("Starting testbench...");
        $display("Initializing inputs...");

        clk          = 0;
        rst          = 1;
        // pc_in        = 32'h00000001;
        // sext_imm_in  = 32'h00000000;
        // rs1_val_in   = 32'h00000000;
        // rs2_val_in   = 32'h00000000;
        // rd_addr_in   = 5'b00000;
        // funct3_in    = 3'b000;
        // reg_write_in = 0;
        // ALUop_in     = 5'b00000;
        // ALUsrcA_in   = 0;
        // ALUsrcB_in   = 0;
        // WBsel_in     = 0;
        // MEMread_in   = 0;
        // MEMwrite_in  = 0;
        // Branch_in    = 0;
        // Jump_in      = 0;
        // Jalr_in      = 0;

        $display("Inputs initialized.");
        $display("pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in");
        $display("%b,%h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 rst, pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in,
                 reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in,
                 MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out,
                 reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out,
                 MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out,
                 reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out,
                 MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        $display("Changing inputs...");

        rst          = 0;
        pc_in        = 32'h11111111;
        sext_imm_in  = 32'h11111111;
        rs1_val_in   = 32'h11111111;
        rs2_val_in   = 32'h11111111;
        rd_addr_in   = 5'b11111;
        funct3_in    = 3'b011;
        reg_write_in = 1'b1;
        ALUop_in     = 5'b01110;
        ALUsrcA_in   = 1'b1;
        ALUsrcB_in   = 1'b1;
        WBsel_in     = 1'b1;
        MEMread_in   = 1'b1;
        MEMwrite_in  = 1'b1;
        Branch_in    = 1'b1;
        Jump_in      = 1'b1;
        Jalr_in      = 1'b1;

        $display("Inputs changed.");
        $display("rst, pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in, reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in");
        $display("%b, %h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 rst, pc_in, sext_imm_in, rs1_val_in, rs2_val_in, rd_addr_in, funct3_in,
                 reg_write_in, ALUop_in, ALUsrcA_in, ALUsrcB_in, WBsel_in,
                 MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out,
                 reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out,
                 MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out, reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b, %b",
                 pc_out, sext_imm_out, rs1_val_out, rs2_val_out, rd_addr_out, funct3_out,
                 reg_write_out, ALUop_out, ALUsrcA_out, ALUsrcB_out, WBsel_out,
                 MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out);

        $display("Testing completed.");
        $finish;
    end

    always #5 clk = ~clk;

endmodule
