
// id_ex_register module

module id_ex_reg(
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

input clk, reg_write_in, ALUsrcA_in, ALUsrcB_in, WBsel_in, MEMread_in, MEMwrite_in, Branch_in, Jump_in, Jalr_in;
input [31:0] pc_in, sext_imm_in, rs1_val_in, rs2_val_in;
input [4:0] rd_addr_in, ALUop_in;
input [2:0] funct3_in;

output reg reg_write_out, ALUsrcA_out, ALUsrcB_out, WBsel_out, MEMread_out, MEMwrite_out, Branch_out, Jump_out, Jalr_out;
output reg [31:0] pc_out, sext_imm_out, rs1_val_out, rs2_val_out;
output reg [4:0] rd_addr_out, ALUop_out;
output reg [2:0] funct3_out;

always @(posedge clk) begin
        pc_out <= pc_in;
        sext_imm_out <= sext_imm_in;
        rs1_val_out <= rs1_val_in;
        rs2_val_out <= rs2_val_in;
        rd_addr_out <= rd_addr_in;
        funct3_out <= funct3_in;
        reg_write_out <= reg_write_in;
        ALUop_out <= ALUop_in;
        ALUsrcA_out <= ALUsrcA_in;
        ALUsrcB_out <= ALUsrcB_in;
        WBsel_out <= WBsel_in;
        MEMread_out <= MEMread_in;
        MEMwrite_out <= MEMwrite_in;
        Branch_out <= Branch_in;
        Jump_out <= Jump_in;
        Jalr_out <= Jalr_in;        
    end
end

endmodule