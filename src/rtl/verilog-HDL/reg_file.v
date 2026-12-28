// RV32I integer register ABI conventions
//
// x0        zero  Hard-wired zero
// x1        ra    Return address
// x2        sp    Stack pointer
// x3        gp    Global pointer
// x4        tp    Thread pointer
// x5        t0    Temporary / alternate link register
// x6-x7     t1-t2 Temporaries (caller-saved)
// x8        s0/fp Saved register / optional frame pointer (callee-saved)
// x9        s1    Saved register (callee-saved)
// x10-x11  a0-a1 Function arguments 0-1 / return values 0-1
// x12-x17  a2-a7 Function arguments 2-7
// x18-x27  s2-s11 Saved registers (callee-saved)
// x28-x31  t3-t6 Temporaries (caller-saved)
//
// Caller-saved: ra, t0-t6, and a0-a7
// Callee-saved: sp, s0/fp, s1-s11

module reg_file(
    input  wire [31:0] wb_val,
    input  wire [4:0]  wb_addr,
    input  wire [4:0]  src1_addr,
    input  wire [4:0]  src2_addr,
    input  wire        reg_write,
    input  wire        clk,
    input  wire        rst,
    output wire [31:0] src1_val,
    output wire [31:0] src2_val
);

    reg [31:0] register [0:31];
    integer i;

    assign src1_val = register[src1_addr];
    assign src2_val = register[src2_addr];

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                register[i] <= 32'b0;
        end else if (reg_write && (wb_addr != 5'b0)) begin
            register[wb_addr] <= wb_val;
        end
    end

endmodule