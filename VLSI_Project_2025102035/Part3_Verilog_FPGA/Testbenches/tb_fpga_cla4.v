`timescale 1ns / 1ps
module tb_fpga_cla4;
    reg         clk = 0;
    reg  [15:0] sw  = 0;
    reg  [3:0]  btn = 0;
    wire [15:0] led;
    wire [3:0]  D0_AN, D1_AN;
    wire [7:0]  D0_SEG, D1_SEG;
    wire [7:0]  ja;
    integer     errors = 0;

    fpga_cla4 #(.SLOW_DIV(8), .FAST_DIV(4)) dut (
        .clk(clk), .sw(sw), .btn(btn), .led(led),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG), .ja(ja));

    always #5 clk = ~clk;                       

    task manual(input [3:0] a, input [3:0] b, input c);
        reg [4:0] e;
        begin
            sw[3:0] = a; sw[7:4] = b; sw[8] = c;
            repeat (20) @(posedge clk);          
            e = a + b + c;
            $display("MANUAL A=%h B=%h Cin=%b -> LEDs Cout=%b S=%h  (expected %b %h) %s",
                     a, b, c, led[4], led[3:0], e[4], e[3:0], ({led[4], led[3:0]} == e) ? "OK" : "FAIL");
            if ({led[4], led[3:0]} != e) errors = errors + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_fpga_cla4.vcd");
        $dumpvars(0, tb_fpga_cla4);
        sw[15] = 0;                              
        manual(4'h3, 4'h4, 1'b0);
        manual(4'hF, 4'h0, 1'b1);
        manual(4'h9, 4'h7, 1'b1);
        manual(4'hA, 4'h5, 1'b0);
        sw[15] = 1; sw[14] = 1;                  
        repeat (16 * 2 * 4 + 20) @(posedge clk);
        $display("AUTO mode, 2 loops of 16 vectors: ERROR LED = %b, PASS LED = %b", led[15], led[14]);
        if (led[15]) errors = errors + 1;
        $display("================ FPGA design simulation: %0d errors ================", errors);
        $finish;
    end
endmodule
