`timescale 1ns / 1ps
module tb_simd8;
    reg  [7:0] a, b;
    reg        cin, simd_mode;
    wire [7:0] s;
    wire       c4, c8;
    reg  [9:0] expected;                  
    wire [9:0] result = {c8, c4, s};
    integer    errors, vec_no;

    simd8 dut (.a(a), .b(b), .cin(cin), .simd_mode(simd_mode), .s(s), .c4(c4), .c8(c8));

    function [9:0] ref_add;
        input [7:0] ra, rb;
        input       rc, rm;
        reg   [4:0] lo, hi;
        begin
            lo = ra[3:0] + rb[3:0] + rc;
            hi = ra[7:4] + rb[7:4] + (rm ? 1'b0 : lo[4]);
            ref_add = {hi[4], lo[4], hi[3:0], lo[3:0]};
        end
    endfunction

    task apply(input [7:0] ta, input [7:0] tb_, input tc, input tm, input [8*80-1:0] what);
        begin
            a = ta; b = tb_; cin = tc; simd_mode = tm; vec_no = vec_no + 1;
            #10;
            expected = ref_add(ta, tb_, tc, tm);
            if (!tm)
                $display("%2d MODE0 8-bit : %h + %h + %b = C8 %b S %h   (C4 %b) | expected C8 %b S %h  %s  (%0s)",
                         vec_no, ta, tb_, tc, c8, s, c4, expected[9], expected[7:0],
                         (result == expected) ? "OK  " : "FAIL", what);
            else
                $display("%2d MODE1 2x4   : hi %h+%h = C8 %b S %h | lo %h+%h+%b = C4 %b S %h | expected %b %h / %b %h  %s  (%0s)",
                         vec_no, ta[7:4], tb_[7:4], c8, s[7:4], ta[3:0], tb_[3:0], tc, c4, s[3:0],
                         expected[9], expected[7:4], expected[8], expected[3:0],
                         (result == expected) ? "OK  " : "FAIL", what);
            if (result != expected) errors = errors + 1;
            #10;
        end
    endtask

    
    reg        clk = 0, en = 1, phase_c = 0;
    wire [7:0] q;
    wire       qc4, qc8;
    simd8_top dut_top (.clk(clk), .en(en), .a(a), .b(b), .cin(cin), .simd_mode(simd_mode),
                       .q(q), .qc4(qc4), .qc8(qc8));
    always #5 if (phase_c) clk = ~clk;

    integer i, bad;
    initial begin
        $dumpfile("tb_simd8.vcd");
        $dumpvars(0, tb_simd8);
        errors = 0; vec_no = 0;
        a = 0; b = 0; cin = 0; simd_mode = 0;
        $display("---------------- PART A: directed vectors ----------------");
        apply(8'h00, 8'h00, 0, 0, "all zero");
        apply(8'hFF, 8'h00, 1, 0, "Cin ripples through all 8 bits to C8 (worst case, Q4a vector)");
        apply(8'hFF, 8'h00, 1, 1, "same operands, 2x4: carry stops at C4, upper nibble = F");
        apply(8'hFF, 8'h00, 0, 0, "all propagate, Cin = 0: no carry");
        apply(8'h0F, 8'h01, 0, 0, "carry from bit 0 crosses into bit 4: 0F + 01 = 10");
        apply(8'h0F, 8'h01, 0, 1, "same, 2x4: carry blocked, S = 00, C4 = 1");
        apply(8'hFF, 8'hFF, 1, 0, "all ones: FF + FF + 1 = 1FF");
        apply(8'hFF, 8'hFF, 1, 1, "all ones, 2x4: 1F and 1E");
        apply(8'h88, 8'h88, 0, 0, "generate in bits 3 and 7: 88 + 88 = 110");
        apply(8'h88, 8'h88, 0, 1, "same, 2x4: 10 and 10");
        apply(8'h5A, 8'hA5, 1, 0, "all propagate + Cin: 5A + A5 + 1 = 100");
        apply(8'h5A, 8'hA5, 1, 1, "same, 2x4: 10 and 0F");
        apply(8'h7F, 8'h01, 0, 0, "7F + 01 = 80: carry into S7");
        apply(8'h7F, 8'h01, 0, 1, "same, 2x4: 10 and 07");
        apply(8'h80, 8'h80, 0, 0, "carry generated in bit 7 only: 80 + 80 = 100");
        apply(8'h80, 8'h80, 0, 1, "same, 2x4: upper 8 + 8 = 10, lower 0");
        apply(8'h39, 8'h47, 0, 0, "mixed: 39 + 47 = 80");
        apply(8'h39, 8'h47, 0, 1, "same, 2x4: 9 + 7 = 10, 3 + 4 = 07");
        apply(8'hC8, 8'h3B, 1, 0, "mixed with Cin: C8 + 3B + 1 = 104");
        apply(8'hC8, 8'h3B, 1, 1, "same, 2x4: 14 and 0F");
        apply(8'h12, 8'h34, 0, 0, "no carries: 12 + 34 = 46");
        apply(8'h12, 8'h34, 0, 1, "no carries, 2x4: same answer 46");
        apply(8'h00, 8'hFF, 1, 0, "B = FF, Cin ripples: 100");
        apply(8'h00, 8'hFF, 1, 1, "same, 2x4: 10 and 0F");
        $display("PART A: %0d of %0d directed vectors correct", vec_no - errors, vec_no);

        $display("---------------- PART B: exhaustive (262144 cases, both modes) ----------------");
        bad = 0;
        for (i = 0; i < 262144; i = i + 1) begin
            {simd_mode, cin, b, a} = i[17:0];
            #1;
            if (result !== ref_add(a, b, cin, simd_mode)) begin
                bad = bad + 1;
                if (bad < 10) $display("FAIL a=%h b=%h cin=%b mode=%b got %h", a, b, cin, simd_mode, result);
            end
        end
        $display("PART B: %0d of 262144 cases correct -> %s", 262144 - bad, bad ? "FAIL" : "PASS");
        errors = errors + bad;

        $display("---------------- PART C: registered top, mode switched on the fly ----------------");
        phase_c = 1;
        a = 8'h0F; b = 8'h01; cin = 0; simd_mode = 0;
        @(negedge clk); $display("t=%0d ns applied 0F+01 mode0 | registered C8 C4 S = %b %b %h", $time, qc8, qc4, q);
        simd_mode = 1;
        @(negedge clk); $display("t=%0d ns applied 0F+01 mode1 | registered C8 C4 S = %b %b %h  <- mode0: 0 1 10", $time, qc8, qc4, q);
        a = 8'hFF; b = 8'h00; cin = 1; simd_mode = 0;
        @(negedge clk); $display("t=%0d ns applied FF+00+1 m0 | registered C8 C4 S = %b %b %h  <- mode1: 0 1 00", $time, qc8, qc4, q);
        if (!(qc8 == 0 && qc4 == 1 && q == 8'h00)) errors = errors + 1;
        a = 8'h00; b = 8'h00; cin = 0;
        @(negedge clk); $display("t=%0d ns applied 00+00+0 m0 | registered C8 C4 S = %b %b %h  <- FF+00+1: 1 1 00", $time, qc8, qc4, q);
        if (!(qc8 == 1 && qc4 == 1 && q == 8'h00)) errors = errors + 1;
        $display("result appears at the 2nd rising edge after it is applied (input register + output register)");
        $display("================ TOTAL: %0d errors ================", errors);
        $finish;
    end
endmodule
