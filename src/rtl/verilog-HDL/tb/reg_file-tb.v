`timescale 1ns/1ps

// Self-checking testbench for reg_file module (Verilog-2001)
//
// Tested Scenarios:
//   1. Synchronous Reset             - Clears all 32 registers (x0-x31) to 0x00000000.
//   2. Basic Write & Async Read      - Writes x1/x2 and verifies dual-port asynchronous
//                                      reads ((x1, x2), (x2, x1), (x1, x1)) between clock edges.
//   3. Hardwired x0 Protection       - Ensures writes to wb_addr = 0 with reg_write = 1 are
//                                      ignored and x0 always reads 0x00000000.
//   4. Write-Enable Guard            - Verifies reg_write = 0 prevents modifying existing
//                                      (x1) or unwritten (x3) registers.
//   5. Overwrite & Boundary Patterns - Sequentially overwrites x1 with 0x00000000,
//                                      0xFFFFFFFF, 0x80000000, 0x7FFFFFFF, and 0x5555AAAA.
//   6. Same-Cycle Read/Write Timing  - Confirms no write-through: reading x5 while writing
//                                      it returns the old value before posedge clk and the
//                                      new value after posedge clk.
//   7. Full 32-Register Sweep        - Writes unique patterns to x0-x31 and reads pairs
//                                      (k, 31-k) to verify independence and rule out aliasing.
//   8. Reset Priority & Mid-Op Clear - Asserts rst = 1 simultaneously with reg_write = 1
//                                      and confirms all 32 registers clear to 0x00000000.
module reg_file_tb;

    // Inputs
    reg  [31:0] wb_val;
    reg  [4:0]  wb_addr;
    reg  [4:0]  src1_addr;
    reg  [4:0]  src2_addr;
    reg         reg_write;
    reg         clk;
    reg         rst;

    // Outputs
    wire [31:0] src1_val;
    wire [31:0] src2_val;

    // Test tracking
    integer     errors;
    integer     test_count;
    integer     k;
    integer     j;
    integer     prev_errors;
    reg  [31:0] expected_k;
    reg  [31:0] expected_j;

    // Unit Under Test (UUT)
    reg_file dut (
        .wb_val    (wb_val),
        .wb_addr   (wb_addr),
        .src1_addr (src1_addr),
        .src2_addr (src2_addr),
        .reg_write (reg_write),
        .clk       (clk),
        .rst       (rst),
        .src1_val  (src1_val),
        .src2_val  (src2_val)
    );

    // 10 ns clock period
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Waveform dump
    initial begin
        $dumpfile("reg_file_tb.vcd");
        $dumpvars(0, reg_file_tb);
    end

    // Helper task: verify both read ports using case equality (catches X/Z)
    task check_reads;
        input [31:0]  exp1;
        input [31:0]  exp2;
        input [511:0] label;
        begin
            test_count = test_count + 1;
            if (src1_val !== exp1) begin
                errors = errors + 1;
                $display("[FAIL] %0s | src1(x%0d): expected=0x%08h, got=0x%08h",
                         label, src1_addr, exp1, src1_val);
            end
            test_count = test_count + 1;
            if (src2_val !== exp2) begin
                errors = errors + 1;
                $display("[FAIL] %0s | src2(x%0d): expected=0x%08h, got=0x%08h",
                         label, src2_addr, exp2, src2_val);
            end
        end
    endtask

    // Helper task: perform a synchronous write cycle cleanly between edges
    task write_reg;
        input [4:0]  addr;
        input [31:0] val;
        input        en;
        begin
            @(negedge clk);
            wb_addr   = addr;
            wb_val    = val;
            reg_write = en;
            @(posedge clk);
            #1;
            @(negedge clk);
            reg_write = 1'b0;
        end
    endtask

    // Main test sequence
    initial begin
        errors     = 0;
        test_count = 0;
        wb_val     = 32'h0000_0000;
        wb_addr    = 5'd0;
        src1_addr  = 5'd0;
        src2_addr  = 5'd0;
        reg_write  = 1'b0;
        rst        = 1'b0;

        $display("============================================================");
        $display("Starting reg_file self-checking testbench");
        $display("============================================================");

        // Test 1: Synchronous Reset
        prev_errors = errors;
        @(negedge clk);
        rst = 1'b1;
        @(posedge clk);
        #1;
        @(negedge clk);
        rst = 1'b0;
        for (k = 0; k < 32; k = k + 1) begin
            src1_addr = k[4:0];
            src2_addr = k[4:0];
            #1;
            check_reads(32'h0000_0000, 32'h0000_0000, "Test 1: Reset clear");
        end
        if (errors == prev_errors)
            $display("[PASS] Test 1: Synchronous Reset (all 32 regs == 0x00000000)");

        // Test 2: Basic Write & Dual-Port Asynchronous Read
        prev_errors = errors;
        write_reg(5'd1, 32'hDEAD_BEEF, 1'b1);
        write_reg(5'd2, 32'hCAFE_BABE, 1'b1);

        // Perform three async reads between clock edges (no posedge clk)
        src1_addr = 5'd1;
        src2_addr = 5'd2;
        #1;
        check_reads(32'hDEAD_BEEF, 32'hCAFE_BABE, "Test 2: Async read (x1,x2)");

        src1_addr = 5'd2;
        src2_addr = 5'd1;
        #1;
        check_reads(32'hCAFE_BABE, 32'hDEAD_BEEF, "Test 2: Async read (x2,x1)");

        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'hDEAD_BEEF, 32'hDEAD_BEEF, "Test 2: Async read (x1,x1)");
        if (errors == prev_errors)
            $display("[PASS] Test 2: Basic Write & Dual-Port Asynchronous Read");

        // Test 3: Hardwired x0 Protection
        prev_errors = errors;
        write_reg(5'd0, 32'hFFFF_FFFF, 1'b1);
        src1_addr = 5'd0;
        src2_addr = 5'd0;
        #1;
        check_reads(32'h0000_0000, 32'h0000_0000, "Test 3: x0 hardwired zero");
        if (errors == prev_errors)
            $display("[PASS] Test 3: Hardwired x0 Protection");

        // Test 4: Write-Enable (reg_write = 0) Guard
        prev_errors = errors;
        write_reg(5'd1, 32'h1234_5678, 1'b0);
        write_reg(5'd3, 32'h8765_4321, 1'b0);
        src1_addr = 5'd1;
        src2_addr = 5'd3;
        #1;
        check_reads(32'hDEAD_BEEF, 32'h0000_0000, "Test 4: reg_write=0 guard");
        if (errors == prev_errors)
            $display("[PASS] Test 4: Write-Enable (reg_write = 0) Guard");

        // Test 5: Overwrite & Boundary Patterns
        prev_errors = errors;
        write_reg(5'd1, 32'h0000_0000, 1'b1);
        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'h0000_0000, 32'h0000_0000, "Test 5: Pattern 0x00000000");

        write_reg(5'd1, 32'hFFFF_FFFF, 1'b1);
        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'hFFFF_FFFF, 32'hFFFF_FFFF, "Test 5: Pattern 0xFFFFFFFF");

        write_reg(5'd1, 32'h8000_0000, 1'b1);
        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'h8000_0000, 32'h8000_0000, "Test 5: Pattern 0x80000000");

        write_reg(5'd1, 32'h7FFF_FFFF, 1'b1);
        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'h7FFF_FFFF, 32'h7FFF_FFFF, "Test 5: Pattern 0x7FFFFFFF");

        write_reg(5'd1, 32'h5555_AAAA, 1'b1);
        src1_addr = 5'd1;
        src2_addr = 5'd1;
        #1;
        check_reads(32'h5555_AAAA, 32'h5555_AAAA, "Test 5: Pattern 0x5555AAAA");
        if (errors == prev_errors)
            $display("[PASS] Test 5: Overwrite & Boundary Patterns");

        // Test 6: Same-Cycle Read/Write Timing (No Write-Through)
        prev_errors = errors;
        write_reg(5'd5, 32'h1111_2222, 1'b1);
        @(negedge clk);
        src1_addr = 5'd5;
        src2_addr = 5'd5;
        wb_addr   = 5'd5;
        wb_val    = 32'h3333_4444;
        reg_write = 1'b1;
        #1;
        check_reads(32'h1111_2222, 32'h1111_2222, "Test 6: Pre-edge old value");
        @(posedge clk);
        #1;
        check_reads(32'h3333_4444, 32'h3333_4444, "Test 6: Post-edge new value");
        @(negedge clk);
        reg_write = 1'b0;
        if (errors == prev_errors)
            $display("[PASS] Test 6: Same-Cycle Read/Write Timing (No Write-Through)");

        // Test 7: Full 32-Register Independence Sweep
        prev_errors = errors;
        for (k = 0; k < 32; k = k + 1) begin
            write_reg(k[4:0], 32'hA500_0000 | (k << 8) | k, 1'b1);
        end
        for (k = 0; k < 32; k = k + 1) begin
            j          = 31 - k;
            expected_k = (k == 0) ? 32'h0000_0000 : (32'hA500_0000 | (k << 8) | k);
            expected_j = (j == 0) ? 32'h0000_0000 : (32'hA500_0000 | (j << 8) | j);
            src1_addr  = k[4:0];
            src2_addr  = j[4:0];
            #1;
            check_reads(expected_k, expected_j, "Test 7: Full 32-reg sweep");
        end
        if (errors == prev_errors)
            $display("[PASS] Test 7: Full 32-Register Independence Sweep");

        // Test 8: Reset Priority Over reg_write & Mid-Operation Clear
        prev_errors = errors;
        @(negedge clk);
        rst       = 1'b1;
        reg_write = 1'b1;
        wb_addr   = 5'd10;
        wb_val    = 32'h9999_8888;
        @(posedge clk);
        #1;
        @(negedge clk);
        rst       = 1'b0;
        reg_write = 1'b0;
        for (k = 0; k < 32; k = k + 1) begin
            src1_addr = k[4:0];
            src2_addr = k[4:0];
            #1;
            check_reads(32'h0000_0000, 32'h0000_0000, "Test 8: Reset priority clear");
        end
        if (errors == prev_errors)
            $display("[PASS] Test 8: Reset Priority Over reg_write & Mid-Op Clear");

        // Summary
        $display("============================================================");
        if (errors == 0)
            $display("PASS: %0d checks passed, 0 errors", test_count);
        else
            $display("FAIL: %0d errors out of %0d checks", errors, test_count);
        $display("============================================================");

        $finish;
    end

endmodule
