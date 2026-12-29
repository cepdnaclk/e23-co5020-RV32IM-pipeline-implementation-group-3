
`timescale 1ns/1ps

// 1. Testbench header (no ports)
module alu_tb;

    // 2. Local signals: reg drives DUT inputs, wire observes DUT outputs
    reg  [31:0] a;
    reg  [31:0] b;
    reg  [4:0]  alu_op;
    wire [31:0] result;

    // 3. Instantiate the ALU (DUT)
    alu dut (
        .a      (a),
        .b      (b),
        .alu_op (alu_op),
        .result (result)
    );

    // 4. Counters and helper task (paste your existing check task here)
    integer pass_count = 0;
    integer fail_count = 0;

    task check;
        input [4:0]      op;
        input [31:0]     in_a;
        input [31:0]     in_b;
        input [31:0]     expected;
        input [8*16-1:0] name;
        begin
            alu_op = op;
            a      = in_a;
            b      = in_b;
            #1; // let combinational logic settle
            if (result === expected) begin
                pass_count = pass_count + 1;
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL [%0s]: op=%b a=%h b=%h -> got %h (expected %h)",
                         name, op, in_a, in_b, result, expected);
            end
        end
    endtask

    // 5. Stimulus block (runs once at simulation start)
    initial begin
        // Record waveforms for GTKWave
        $dumpfile("src/rtl/verilog-HDL/waveforms/alu-tb.vcd");
        $dumpvars(0, alu_tb);

        // Initialize inputs
        a      = 32'd0;
        b      = 32'd0;
        alu_op = 5'd0;
        #1;

        // ADD (5'b00000)
        check(5'b00000, 32'd10,        32'd5,        32'd15,        "ADD_basic");
        check(5'b00000, 32'hFFFF_FFFF, 32'd1,        32'h0000_0000, "ADD_wrap");
        check(5'b00000, 32'h7FFF_FFFF, 32'd1,        32'h8000_0000, "ADD_s_ovf");
        check(5'b00000, 32'hFFFF_FFFB, 32'd3,        32'hFFFF_FFFE, "ADD_neg");

        // SUB (5'b00001)
        check(5'b00001, 32'd10,        32'd5,        32'd5,         "SUB_basic");
        check(5'b00001, 32'd5,         32'd10,       32'hFFFF_FFFB, "SUB_neg");
        check(5'b00001, 32'd0,         32'd1,        32'hFFFF_FFFF, "SUB_wrap");
        check(5'b00001, 32'h8000_0000, 32'd1,        32'h7FFF_FFFF, "SUB_s_ovf");

        // SLL (5'b00010) — only b[4:0] is used
        check(5'b00010, 32'h0000_0001, 32'd0,        32'h0000_0001, "SLL_0");
        check(5'b00010, 32'h0000_0001, 32'd1,        32'h0000_0002, "SLL_1");
        check(5'b00010, 32'h0000_0001, 32'd31,       32'h8000_0000, "SLL_31");
        check(5'b00010, 32'h0000_0001, 32'd32,       32'h0000_0001, "SLL_32_mask");
        check(5'b00010, 32'h0000_0001, 32'd33,       32'h0000_0002, "SLL_33_mask");

        // SLT (5'b00011) — signed comparison
        check(5'b00011, 32'hFFFF_FFFF, 32'd1,        32'd1,         "SLT_neg_lt_pos");
        check(5'b00011, 32'd1,         32'hFFFF_FFFF, 32'd0,        "SLT_pos_lt_neg");
        check(5'b00011, 32'd5,         32'd5,        32'd0,         "SLT_eq");
        check(5'b00011, 32'h8000_0000, 32'h7FFF_FFFF, 32'd1,        "SLT_min_max");

        // SLTU (5'b00100) — unsigned comparison
        check(5'b00100, 32'hFFFF_FFFF, 32'd1,        32'd0,         "SLTU_big_lt_1");
        check(5'b00100, 32'd1,         32'hFFFF_FFFF, 32'd1,        "SLTU_1_lt_big");
        check(5'b00100, 32'd5,         32'd5,        32'd0,         "SLTU_eq");
        check(5'b00100, 32'd0,         32'h8000_0000, 32'd1,        "SLTU_0_lt_msb");

        // XOR (5'b00101)
        check(5'b00101, 32'hAAAA_5555, 32'h5555_AAAA, 32'hFFFF_FFFF, "XOR_comp");
        check(5'b00101, 32'h1234_5678, 32'h1234_5678, 32'h0000_0000, "XOR_self");
        check(5'b00101, 32'hAAAA_5555, 32'hFFFF_FFFF, 32'h5555_AAAA, "XOR_inv");

        // SRL (5'b00110) — logical right shift (fills with 0)
        check(5'b00110, 32'h8000_0000, 32'd0,        32'h8000_0000, "SRL_0");
        check(5'b00110, 32'h8000_0000, 32'd4,        32'h0800_0000, "SRL_4");
        check(5'b00110, 32'h8000_0000, 32'd31,       32'h0000_0001, "SRL_31");
        check(5'b00110, 32'h8000_0000, 32'd36,       32'h0800_0000, "SRL_36_mask");

        // SRA (5'b00111) — arithmetic right shift (preserves sign bit)
        check(5'b00111, 32'h8000_0000, 32'd0,        32'h8000_0000, "SRA_0");
        check(5'b00111, 32'h8000_0000, 32'd4,        32'hF800_0000, "SRA_4_neg");
        check(5'b00111, 32'h8000_0000, 32'd31,       32'hFFFF_FFFF, "SRA_31_neg");
        check(5'b00111, 32'h8000_0000, 32'd36,       32'hF800_0000, "SRA_36_mask");
        check(5'b00111, 32'h7000_0000, 32'd4,        32'h0700_0000, "SRA_4_pos");

        // OR (5'b01000)
        check(5'b01000, 32'hAAAA_5555, 32'h5555_AAAA, 32'hFFFF_FFFF, "OR_comp");
        check(5'b01000, 32'h1234_0000, 32'h0000_5678, 32'h1234_5678, "OR_combine");

        // AND (5'b01001)
        check(5'b01001, 32'hAAAA_5555, 32'h5555_AAAA, 32'h0000_0000, "AND_comp");
        check(5'b01001, 32'h1234_5678, 32'h0000_FFFF, 32'h0000_5678, "AND_mask");

        // PASS_B (5'b01010)
        check(5'b01010, 32'hDEAD_BEEF, 32'h1234_5000, 32'h1234_5000, "PASS_B_basic");
        check(5'b01010, 32'hFFFF_FFFF, 32'h0000_0000, 32'h0000_0000, "PASS_B_zero");

        // MUL (5'b10000) — low 32 bits
        check(5'b10000, 32'd6,         32'd7,         32'd42,        "MUL_basic");
        check(5'b10000, 32'hFFFF_FFFE, 32'd3,         32'hFFFF_FFFA, "MUL_neg_pos");
        check(5'b10000, 32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'd1,         "MUL_neg_neg");
        check(5'b10000, 32'h1000_0000, 32'h0000_0010, 32'h0000_0000, "MUL_low_wrap");

        // MULH (5'b10001) — signed * signed, high 32 bits
        check(5'b10001, 32'hFFFF_FFFE, 32'd3,         32'hFFFF_FFFF, "MULH_neg_pos");
        check(5'b10001, 32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'h0000_0000, "MULH_neg_neg");
        check(5'b10001, 32'h4000_0000, 32'h0000_0004, 32'h0000_0001, "MULH_pos_hi");
        check(5'b10001, 32'h8000_0000, 32'h8000_0000, 32'h4000_0000, "MULH_min_min");

        // MULHSU (5'b10010) — signed(a) * unsigned(b), high 32 bits
        check(5'b10010, 32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'hFFFF_FFFF, "MULHSU_neg_max");
        check(5'b10010, 32'h0000_0002, 32'h8000_0000, 32'h0000_0001, "MULHSU_pos_msb");
        check(5'b10010, 32'h8000_0000, 32'h8000_0000, 32'hC000_0000, "MULHSU_min_msb");

        // MULHU (5'b10011) — unsigned * unsigned, high 32 bits
        check(5'b10011, 32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'hFFFF_FFFE, "MULHU_max_max");
        check(5'b10011, 32'h8000_0000, 32'h8000_0000, 32'h4000_0000, "MULHU_msb_msb");
        check(5'b10011, 32'h1000_0000, 32'h0000_0010, 32'h0000_0001, "MULHU_hi");

        // DIV (5'b10100) — signed, truncates toward zero
        check(5'b10100, 32'd20,        32'd6,         32'd3,         "DIV_pos_pos");
        check(5'b10100, 32'hFFFF_FFF9, 32'd3,         32'hFFFF_FFFE, "DIV_neg_pos");
        check(5'b10100, 32'd7,         32'hFFFF_FFFD, 32'hFFFF_FFFE, "DIV_pos_neg");
        check(5'b10100, 32'hFFFF_FFF9, 32'hFFFF_FFFD, 32'd2,         "DIV_neg_neg");
        check(5'b10100, 32'd10,        32'd0,         32'hFFFF_FFFF, "DIV_by_zero");
        check(5'b10100, 32'h8000_0000, 32'hFFFF_FFFF, 32'h8000_0000, "DIV_s_ovf");

        // DIVU (5'b10101) — unsigned
        check(5'b10101, 32'd20,        32'd6,         32'd3,         "DIVU_basic");
        check(5'b10101, 32'hFFFF_FFFE, 32'd2,         32'h7FFF_FFFF, "DIVU_unsigned");
        check(5'b10101, 32'h1234_5678, 32'd0,         32'hFFFF_FFFF, "DIVU_by_zero");

        // REM (5'b10110) — signed remainder (sign matches dividend a)
        check(5'b10110, 32'd20,        32'd6,         32'd2,         "REM_pos_pos");
        check(5'b10110, 32'hFFFF_FFF9, 32'd3,         32'hFFFF_FFFF, "REM_neg_pos");
        check(5'b10110, 32'd7,         32'hFFFF_FFFD, 32'd1,         "REM_pos_neg");
        check(5'b10110, 32'hFFFF_FFF9, 32'hFFFF_FFFD, 32'hFFFF_FFFF, "REM_neg_neg");
        check(5'b10110, 32'd10,        32'd0,         32'd10,        "REM_by_zero");
        check(5'b10110, 32'h8000_0000, 32'hFFFF_FFFF, 32'd0,         "REM_s_ovf");

        // REMU (5'b10111) — unsigned remainder
        check(5'b10111, 32'd20,        32'd6,         32'd2,         "REMU_basic");
        check(5'b10111, 32'hFFFF_FFFF, 32'd10,        32'd5,         "REMU_unsigned");
        check(5'b10111, 32'h1234_5678, 32'd0,         32'h1234_5678, "REMU_by_zero");

        // Default (unused alu_op values)
        check(5'b01011, 32'd123,       32'd456,       32'h0000_0000, "DEF_01011");
        check(5'b11111, 32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'h0000_0000, "DEF_11111");

        // Final summary
        $display("----------------------------------------");
        $display("PASSED: %0d | FAILED: %0d", pass_count, fail_count);
        $display("----------------------------------------");

        $finish; // stop simulation
    end

// 6. Close module
endmodule