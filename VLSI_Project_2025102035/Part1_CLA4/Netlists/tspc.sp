.param lam=0.09u
.param Lmin='2*lam'

.subckt nfet d g s b w=3
M1 d g s b CMOSN W={w*lam} L={Lmin} AD={w*lam*5*lam} AS={w*lam*5*lam} PD={2*(w*lam+5*lam)} PS={2*(w*lam+5*lam)}
.ends

.subckt pfet d g s b w=6
M1 d g s b CMOSP W={w*lam} L={Lmin} AD={w*lam*5*lam} AS={w*lam*5*lam} PD={2*(w*lam+5*lam)} PS={2*(w*lam+5*lam)}
.ends

.subckt inv in out vdd gnd wp=6 wn=3
Xp out in vdd vdd pfet w={wp}
Xn out in gnd gnd nfet w={wn}
.ends

.subckt tspc d clk q qb vdd gnd
Xm1 n1 d   vdd vdd pfet w=8
Xm2 na clk n1  vdd pfet w=8
Xm3 na d   gnd gnd nfet w=4
Xm4 nb clk vdd vdd pfet w=8
Xm5 nb na  n2  gnd nfet w=8
Xm6 n2 clk gnd gnd nfet w=8
Xm7 qn nb  vdd vdd pfet w=10
Xm8 qn clk n3  gnd nfet w=10
Xm9 n3 nb  gnd gnd nfet w=10
Xo1 qn q  vdd gnd inv wp=16 wn=8
Xo2 q  qb vdd gnd inv wp=12 wn=6
.ends

