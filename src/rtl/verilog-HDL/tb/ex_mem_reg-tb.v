
// Testbench for ex_mem_reg module

module ex_mem_reg_tb;

    // Clock
    reg             clk;
    reg             rst;

    // Inputs
    reg     [31:0]  pc_in;
    reg     [31:0]  ALU_result_in;
    reg     [4:0]   rd_addr_in;
    reg     [31:0]  rs2_val_in;
    reg     [2:0]   funct3_in;
    reg             reg_write_in;
    reg     [1:0]   WBsel_in;
    reg             MEMread_in;
    reg             MEMwrite_in;

    // Outputs
    wire    [31:0]  pc_out;
    wire    [31:0]  ALU_result_out;
    wire    [4:0]   rd_addr_out;
    wire    [31:0]  rs2_val_out;
    wire    [2:0]   funct3_out;
    wire            reg_write_out;
    wire    [1:0]   WBsel_out;
    wire            MEMread_out;
    wire            MEMwrite_out;

    ex_mem_reg test_id_ex_reg (
        .clk           (clk),
        .rst           (rst),
        .pc_in         (pc_in),
        .ALU_result_in (ALU_result_in),
        .rd_addr_in    (rd_addr_in),
        .rs2_val_in    (rs2_val_in),
        .funct3_in     (funct3_in),
        .reg_write_in  (reg_write_in),
        .WBsel_in      (WBsel_in),
        .MEMread_in    (MEMread_in),
        .MEMwrite_in   (MEMwrite_in),
        
        .pc_out        (pc_out),
        .ALU_result_out(ALU_result_out),
        .rd_addr_out   (rd_addr_out),
        .rs2_val_out   (rs2_val_out),
        .funct3_out    (funct3_out),
        .reg_write_out (reg_write_out),
        .WBsel_out     (WBsel_out),
        .MEMread_out   (MEMread_out),
        .MEMwrite_out  (MEMwrite_out)
    );

    initial begin
        $display("Starting testbench...");
        $display("Initializing inputs...");

        clk          = 0;
        rst          = 1;

        $display("Inputs initialized.");
        $display("rst, pc_in, ALU_result_in, rd_addr_in, rs2_val_in, funct3_in, reg_write_in, WBsel_in, MEMread_in, MEMwrite_in");
        $display("%b,%h, %h, %h, %h, %b, %b, %b, %b, %b",
                 rst, pc_in, ALU_result_in, rd_addr_in, rs2_val_in, funct3_in,
                 reg_write_in, WBsel_in, MEMread_in, MEMwrite_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out, reg_write_out, WBsel_out, MEMread_out, MEMwrite_out");
        $display("%h, %h, %b, %h, %b, %b, %b, %b, %b",
                 pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out,
                 reg_write_out, WBsel_out, MEMread_out, MEMwrite_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out, reg_write_out, WBsel_out, MEMread_out, MEMwrite_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b",
                 pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out,
                 reg_write_out, WBsel_out, MEMread_out, MEMwrite_out);

        $display("Changing inputs...");

        rst          = 0;
        pc_in        = 32'h11111111;
        ALU_result_in = 32'h22222222;
        rd_addr_in   = 5'b10101;
        rs2_val_in   = 32'h33333333;
        funct3_in    = 3'b101;
        reg_write_in  = 1'b1;
        WBsel_in      = 2'b10;
        MEMread_in    = 1'b1;
        MEMwrite_in   = 1'b0;
        MEMwrite_in   = 1'b0;

        $display("Inputs changed.");
        $display("rst, pc_in, ALU_result_in, rd_addr_in, rs2_val_in, funct3_in, reg_write_in, WBsel_in, MEMread_in, MEMwrite_in");
        $display("%b, %h, %h, %h, %h, %b, %b, %b, %b, %b",
                 rst, pc_in, ALU_result_in, rd_addr_in, rs2_val_in, funct3_in,
                 reg_write_in, WBsel_in, MEMread_in, MEMwrite_in);

        $display("Printing outputs before clock edge...");
        $display("pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out, reg_write_out, WBsel_out, MEMread_out, MEMwrite_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b",
                 pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out,
                 reg_write_out, WBsel_out, MEMread_out, MEMwrite_out);

        #10;

        $display("Printing outputs after clock edge...");
        $display("pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out, reg_write_out, WBsel_out, MEMread_out, MEMwrite_out");
        $display("%h, %h, %h, %h, %b, %b, %b, %b, %b",
                 pc_out, ALU_result_out, rd_addr_out, rs2_val_out, funct3_out,
                 reg_write_out, WBsel_out, MEMread_out, MEMwrite_out);

        $display("Testing completed.");
        $finish;
    end

    always #5 clk = ~clk;

endmodule
