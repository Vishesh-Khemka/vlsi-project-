`timescale 1ns / 1ps
module tb_fpga_simd8;
    reg         clk = 0;
    reg  [15:0] sw  = 0;
    reg  [3:0]  btn = 0;
    wire [15:0] led;
    wire [3:0]  D0_AN, D1_AN;
    wire [7:0]  D0_SEG, D1_SEG, ja;
    integer     errors = 0;

    fpga_simd8 #(.SLOW_DIV(8), .FAST_DIV(4), .DEB_DIV(4)) dut (
        .clk(clk), .sw(sw), .btn(btn), .led(led),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG), .ja(ja));
    always #5 clk = ~clk;

    task press(input integer k);
        begin btn[k] = 1; repeat (20) @(posedge clk); btn[k] = 0; repeat (20) @(posedge clk); end
    endtask
    task check(input [7:0] a, input [7:0] b, input c, input m);
        reg [4:0] lo, hi; reg [9:0] e;
        begin
            sw = {b, a};
            repeat (30) @(posedge clk);
            lo = a[3:0] + b[3:0] + c;  hi = a[7:4] + b[7:4] + (m ? 1'b0 : lo[4]);
            e  = {hi[4], lo[4], hi[3:0], lo[3:0]};
            $display("MANUAL A=%h B=%h Cin=%b MODE=%b -> LEDs C8=%b C4=%b S=%h (expected %b %b %h) %s",
                     a, b, c, m, led[9], led[8], led[7:0], e[9], e[8], e[7:0],
                     ({led[9], led[8], led[7:0]} == e) ? "OK" : "FAIL");
            if ({led[9], led[8], led[7:0]} != e) errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_fpga_simd8.vcd");
        $dumpvars(0, tb_fpga_simd8);
        repeat (10) @(posedge clk);
        check(8'h0F, 8'h01, 0, 0);
        press(1);                               
        check(8'h0F, 8'h01, 0, 1);
        press(0);                              
        check(8'hFF, 8'h00, 1, 1);
        press(1);                               
        check(8'hFF, 8'h00, 1, 0);
        check(8'h5A, 8'hA5, 1, 0);
        press(0);                               
        press(3);                               
        press(2);                               
        repeat (16 * 2 * 4 + 40) @(posedge clk);
        $display("AUTO mode, 2 loops of 16 vectors: ERROR LED = %b, PASS LED = %b", led[15], led[14]);
        if (led[15]) errors = errors + 1;
        $display("================ FPGA design simulation: %0d errors ================", errors);
        $finish;
    end
endmodule
