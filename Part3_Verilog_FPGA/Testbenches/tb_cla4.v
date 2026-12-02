`timescale 1ns / 1ps
module tb_cla4;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] s;
    wire       cout;
    reg  [4:0] expected;
    integer    i, errors, vec_no;

    cla4 dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

    wire [4:0] result = {cout, s};

    task apply(input [3:0] ta, input [3:0] tb_, input tc, input [8*64-1:0] what);
        begin
            a = ta; b = tb_; cin = tc; vec_no = vec_no + 1;
            #10;
            expected = ta + tb_ + tc;
            $display("%2d  A=%h B=%h Cin=%b | S=%h Cout=%b | expected %h %b  %s  (%0s)",
                     vec_no, ta, tb_, tc, s, cout, expected[3:0], expected[4],
                     (result == expected) ? "OK  " : "FAIL", what);
            if (result != expected) errors = errors + 1;
            #10;
        end
    endtask

    reg        clk = 0, en = 1;
    wire [3:0] q;
    wire       qc;
    cla4_top dut_top (.clk(clk), .en(en), .a(a), .b(b), .cin(cin), .q(q), .qc(qc));
    reg        phase_c = 0;
    always #5 if (phase_c) clk = ~clk;

    initial begin
        $dumpfile("tb_cla4.vcd");          
        $dumpvars(0, tb_cla4);
        errors = 0; vec_no = 0;
        a = 0; b = 0; cin = 0;
        $display("---------------- PART A: directed vectors ----------------");
        apply(4'h0, 4'h0, 1'b0, "all zero, no carry anywhere");
        apply(4'hF, 4'h0, 1'b1, "Cin propagates through all 4 bits to Cout (longest path)");
        apply(4'hF, 4'h0, 1'b0, "same propagate pattern, Cin = 0: no carry");
        apply(4'hF, 4'hF, 1'b1, "all ones: generate in every bit");
        apply(4'h5, 4'hA, 1'b0, "p = 1111, no generate, Cin = 0");
        apply(4'h5, 4'hA, 1'b1, "p = 1111 with Cin = 1: Cout = 1, S = 0");
        apply(4'h8, 4'h8, 1'b0, "generate only in bit 3 -> Cout");
        apply(4'h1, 4'h1, 1'b0, "generate in bit 0 -> c1");
        apply(4'h7, 4'h1, 1'b0, "g0 propagates through bits 1-2 to S3");
        apply(4'hF, 4'h1, 1'b0, "g0 propagates all the way to Cout");
        apply(4'h3, 4'h4, 1'b1, "mixed");
        apply(4'h9, 4'h6, 1'b1, "p = 1111 again, other operands");
        apply(4'hC, 4'h3, 1'b0, "mixed, no carry out");
        apply(4'hE, 4'h2, 1'b1, "carry from bit 1 to Cout");
        apply(4'h6, 4'h6, 1'b0, "two generates (bits 1, 2)");
        apply(4'h0, 4'hF, 1'b1, "B = F, Cin ripples");
        $display("PART A: %0d of %0d directed vectors correct", vec_no - errors, vec_no);

        $display("---------------- PART B: exhaustive (512 vectors) ----------------");
        begin : exhaustive
            integer bad;
            bad = 0;
            for (i = 0; i < 512; i = i + 1) begin
                {cin, b, a} = i[8:0];
                #1;
                expected = a + b + cin;
                if ({cout, s} !== expected) begin
                    bad = bad + 1;
                    $display("FAIL A=%h B=%h Cin=%b got %h expected %h", a, b, cin, {cout, s}, expected);
                end
            end
            $display("PART B: %0d of 512 combinations correct -> %s", 512 - bad, bad ? "FAIL" : "PASS");
            errors = errors + bad;
        end

        $display("---------------- PART C: registered top (input regs -> CLA -> output regs) ----------------");
        phase_c = 1;
        a = 4'hF; b = 4'h0; cin = 1;
        @(negedge clk); $display("t=%0d ns  applied F+0+1 | registered Cout,S = %b %h", $time, qc, q);
        a = 4'h5; b = 4'hA; cin = 0;
        @(negedge clk); $display("t=%0d ns  applied 5+A+0 | registered Cout,S = %b %h  <- F+0+1 = 1 0", $time, qc, q);
        a = 4'h8; b = 4'h8; cin = 0;
        @(negedge clk); $display("t=%0d ns  applied 8+8+0 | registered Cout,S = %b %h  <- 5+A+0 = 0 f", $time, qc, q);
        a = 4'h0; b = 4'h0; cin = 0;
        @(negedge clk); $display("t=%0d ns  applied 0+0+0 | registered Cout,S = %b %h  <- 8+8+0 = 1 0", $time, qc, q);
        @(negedge clk); $display("t=%0d ns                | registered Cout,S = %b %h  <- 0+0+0 = 0 0", $time, qc, q);
        if (!(qc == 0 && q == 0)) errors = errors + 1;
        $display("result appears at the 2nd rising edge after it is applied (input register + output register)");
        $display("================ TOTAL: %0d errors ================", errors);
        $finish;
    end
endmodule
