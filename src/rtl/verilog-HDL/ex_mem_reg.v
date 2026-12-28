
module ex_mem_reg(

    input   wire            clk,
    input   wire            rst,

    input   wire    [31:0]  pc_in,
    input   wire    [31:0]  ALU_result_in,
    input   wire    [4:0]   rd_addr_in,
    input   wire    [31:0]  rs2_val_in,
    input   wire    [2:0]   funct3_in,
    input   wire            reg_write_in,
    input   wire    [1:0]   WBsel_in,
    input   wire            MEMread_in,
    input   wire            MEMwrite_in,

    output  reg     [31:0]  pc_out,
    output  reg     [31:0]  ALU_result_out,
    output  reg     [4:0]   rd_addr_out,
    output  reg     [31:0]  rs2_val_out,
    output  reg     [2:0]   funct3_out,
    output  reg             reg_write_out,
    output  reg     [1:0]   WBsel_out,
    output  reg             MEMread_out,
    output  reg             MEMwrite_out
);

    always @(posedge clk) begin

        if (rst) begin
            // Reset all outputs to zero
            pc_out          <= 32'b0;
            ALU_result_out  <= 32'b0;
            rd_addr_out     <= 5'b0;
            rs2_val_out     <= 32'b0;
            funct3_out      <= 3'b0;
            reg_write_out   <= 1'b0;
            WBsel_out       <= 2'b0;
            MEMread_out     <= 1'b0;
            MEMwrite_out    <= 1'b0;            
        end
        else begin
            //PC
            pc_out          <= pc_in;

            // ALU result
            ALU_result_out  <= ALU_result_in;

            // Registers
            rd_addr_out     <= rd_addr_in;      // Register destination address (Writeback Register)
            rs2_val_out     <= rs2_val_in;      // Register source 2 value (for store instructions)

            // funct3
            funct3_out      <= funct3_in;

            // Register Writeback Control Signal
            reg_write_out   <= reg_write_in;

            // WriteBack mux Control Signal
            WBsel_out       <= WBsel_in;

            // Memory Load Store Control Signals
            MEMread_out     <= MEMread_in;
            MEMwrite_out    <= MEMwrite_in;
        end
    end
endmodule