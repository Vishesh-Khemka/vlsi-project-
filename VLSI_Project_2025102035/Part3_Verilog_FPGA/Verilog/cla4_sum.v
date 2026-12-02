module cla4_sum (
    input  c0,
    input  c0b,
    input  [3:0] p,
    input  pbs0,
    input  x1, x2, x3,
    input  h0, h1, h2,
    input  nh0, nh1, nh2, nh3,
    input  tb3,
    output [3:0] s,
    output c4
);
    wire pbs1, pbs2, pbs3;

    not (pbs1, p[1]);
    not (pbs2, p[2]);
    not (pbs3, p[3]);

    assign s[0] = ~((c0 & p[0]) | (c0b & pbs0));
    assign s[1] = ~((h0 & x1)   | (nh0 & pbs1));
    assign s[2] = ~((h1 & x2)   | (nh1 & pbs2));
    assign s[3] = ~((h2 & x3)   | (nh2 & pbs3));

    nor (c4, tb3, nh3);
endmodule
