module id_ex_reg(

    input   wire        clk,

    input   wire    [31:0]  pc_in,
    input   wire    [31:0]  sext_imm_in,
    input   wire    [31:0]  rs1_val_in,
    input   wire    [31:0]  rs2_val_in,
    input   wire    [4:0]   rd_addr_in,
    input   wire    [2:0]   funct3_in,
    input   wire            reg_write_in,
    input   wire    [4:0]   ALUop_in,
    input   wire            ALUsrcA_in,
    input   wire            ALUsrcB_in,
    input   wire            WBsel_in,
    input   wire            MEMread_in,
    input   wire            MEMwrite_in,
    input   wire            Branch_in,
    input   wire            Jump_in,
    input   wire            Jalr_in,

    output reg      [31:0]  pc_out,
    output reg      [31:0]  sext_imm_out,
    output reg      [31:0]  rs1_val_out,
    output reg      [31:0]  rs2_val_out,
    output reg      [4:0]   rd_addr_out,
    output reg      [2:0]   funct3_out,
    output reg              reg_write_out,
    output reg      [4:0]   ALUop_out,
    output reg              ALUsrcA_out,
    output reg              ALUsrcB_out,
    output reg              WBsel_out,
    output reg              MEMread_out,
    output reg              MEMwrite_out,
    output reg              Branch_out,
    output reg              Jump_out,
    output reg              Jalr_out
);

always @(posedge clk) begin

        // PC
        pc_out          <= pc_in;

        // Sign extended immediate value
        sext_imm_out    <= sext_imm_in;
        
        // Register
        rs1_val_out     <= rs1_val_in;      // Register 1 output
        rs2_val_out     <= rs2_val_in;      // Register 2 output
        rd_addr_out     <= rd_addr_in;      // Write Back address
        reg_write_out   <= reg_write_in;    // RegWrite
        
        // funct3
        funct3_out      <= funct3_in;
        
        // ALU
        ALUop_out       <= ALUop_in;

        // ALU src A and B
        ALUsrcA_out     <= ALUsrcA_in;
        ALUsrcB_out     <= ALUsrcB_in;
        
        // WriteBack mux
        WBsel_out       <= WBsel_in;
        
        // Memory
        MEMread_out     <= MEMread_in;
        MEMwrite_out    <= MEMwrite_in;
        
        // Branching and Jumping
        Branch_out      <= Branch_in;
        Jump_out        <= Jump_in;
        Jalr_out        <= Jalr_in;        
    end

endmodule