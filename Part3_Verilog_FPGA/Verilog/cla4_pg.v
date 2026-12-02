module cla4_pg (
    input  [3:0] a,
    input  [3:0] ab,
    input  [3:0] b,
    input  [3:0] bb,
    output [3:0] p,
    output g0,
    output GG1, GG2, GG3,
    output PP1, PP2, PP3,
    output pbs0,
    output x1, x2, x3,
    output tb3
);
    wire [3:0] nab, tb, pb, pbs;
    wire [2:0] t;
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : gbit
            nand (nab[i], a[i], b[i]);
            nor  (tb[i],  a[i], b[i]);
            assign pb[i] = ~((a[i] & bb[i]) | (ab[i] & b[i]));
            not  (p[i],   pb[i]);
            not  (pbs[i], p[i]);
        end
        for (i = 0; i < 3; i = i + 1) begin : tr
            not (t[i], tb[i]);
        end
    endgenerate
    not  (g0,  nab[0]);
    nand (GG1, nab[1], nab[0]);
    nand (GG2, nab[2], nab[1]);
    nand (GG3, nab[3], nab[2]);
    nor  (PP1, pb[1], pb[0]);
    nor  (PP2, tb[0], pb[1], pb[2]);
    nor  (PP3, tb[1], pb[2], pb[3]);
    assign x1 = ~((p[1] & tb[0]) | (pbs[1] & t[0]));
    assign x2 = ~((p[2] & tb[1]) | (pbs[2] & t[1]));
    assign x3 = ~((p[3] & tb[2]) | (pbs[3] & t[2]));
    assign pbs0 = pbs[0];
    assign tb3  = tb[3];
endmodule
