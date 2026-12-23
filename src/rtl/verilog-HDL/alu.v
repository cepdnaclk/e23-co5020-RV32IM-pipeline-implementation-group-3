`timescale 1ns/1ps

module alu (
    input   wire    [31:0]  a,
    input   wire    [31:0]  b,
    input   wire    [4:0]   alu_op,
    output  reg     [31:0]  result


);
    // A temporary reg for store 64 bit multiplication results
    reg             [63:0]  result_64bit;


    always @(*) begin

        // Default assignment prevents inferred latches
        result = 32'b0; 
        result_64bit = 64'd0;

        case (alu_op)

        // ADD: rd <- rs1 + rs2 (two's-complement wrap-around; signed/unsigned addition is identical)
            5'b00000:
                begin
                    result = a + b;
                end
        
        // SUB: rd <- rs1 - rs2 (two's-complement wrap-around; used for SUB)
            5'b00001:
                begin
                    result = a - b;
                end
        
        // SLL: Logical left shift; RV32I only uses lower 5 bits b[4:0] as shift amount (0..31)
            5'b00010:
                begin
                    result = a << b[4:0];
                end

        // SLT: Signed less-than; explicit $signed() required because Verilog ports default to unsigned
            5'b00011:
                begin
                    result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
                end
        
        // SLTU: Unsigned less-than; compares a and b as unsigned 32-bit values
            5'b00100:
                begin
                    result = (a < b) ? 32'd1 : 32'd0;
                end
        
        // XOR: Bitwise exclusive OR
            5'b00101:
                begin
                    result = a ^ b;
                end

        // SRL: Logical right shift (shifts in 0s from MSB); uses lower 5 bits b[4:0]
            5'b00110:
                begin
                    result = a >> b[4:0];
                end
        
        // SRA: Arithmetic right shift (preserves sign bit a[31]); $signed() is REQUIRED for >>> in Verilog
            5'b00111:
                begin
                    result = $signed(a) >>> b[4:0];
                end

        // OR: Bitwise OR
            5'b01000:
                begin
                    result = a | b;
                end

        // AND: Bitwise AND
            5'b01001:
                begin
                    result = a & b;
                end

        // PASS_B: Passes operand B unchanged (useful for LUI when not using ALUSrcA = 0 + ADD)
            5'b01010:
                begin
                    result = b;
                end

        // MUL: Lower 32 bits of 32x32 product (identical for signed and unsigned low half)
            5'b10000:
                begin
                    result_64bit = $signed({{32{a[31]}}, a}) * $signed({{32{b[31]}}, b});
                    result = result_64bit[31:0];
                end

        // MULH: Upper 32 bits of signed(a) * signed(b)
            5'b10001:
                begin
                    result_64bit = $signed({{32{a[31]}}, a}) * $signed({{32{b[31]}}, b});
                    result = result_64bit[63:32];
                end

        // MULHSU: Upper 32 bits of signed(a) * unsigned(b) (a sign-extended, b zero-extended to 64 bits)
            5'b10010:
                begin
                    result_64bit = $signed({{32{a[31]}}, a}) * $signed({32'b0, b});
                    result = result_64bit[63:32];
                end

        // MULHU: Upper 32 bits of unsigned(a) * unsigned(b) (both zero-extended to 64 bits)
            5'b10011:
                begin
                    result_64bit = {32'b0, a} * {32'b0, b};
                    result = result_64bit[63:32];
                end

        // DIV: Signed integer division (truncates toward zero)
        // Special cases (RISC-V spec): b == 0 -> -1 (0xFFFF_FFFF); -2^31 / -1 -> -2^31 (0x8000_0000)
            5'b10100:
                begin
                    if (b == 32'd0) begin
                        result = 32'hFFFF_FFFF;
                    end

                    else if (a == 32'h8000_0000 && b == 32'hFFFF_FFFF) begin
                        result = 32'h8000_0000;
                    end

                    else begin
                        result = $signed(a) / $signed(b);
                    end
                end

        // DIVU: Unsigned integer division
        // Special case (RISC-V spec): b == 0 -> 2^32 - 1 (0xFFFF_FFFF)
            5'b10101:
                begin
                    result = (b == 32'd0) ? 32'hFFFF_FFFF : a / b;
                end

        // REM: Signed remainder (sign matches dividend a)
        // Special cases (RISC-V spec): b == 0 -> a; -2^31 % -1 -> 0
            5'b10110:
                begin
                    if (b == 32'd0) begin
                        result = a;
                    end
                    else if (a == 32'h8000_0000 && b == 32'hFFFF_FFFF) begin
                        result = 32'd0;
                    end
                    else begin
                        result = $signed(a) % $signed(b);
                    end
                end

        // REMU: Unsigned remainder
        // Special case (RISC-V spec): b == 0 -> a
            5'b10111:
                begin
                    result = (b == 32'd0) ? a : a % b;
                end

            default:
                result = 32'b0;
        
        endcase

    end

endmodule





