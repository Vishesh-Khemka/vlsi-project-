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

.subckt nand2 a b out vdd gnd wp=6 wn=6
Xp1 out a vdd vdd pfet w={wp}
Xp2 out b vdd vdd pfet w={wp}
Xn1 out a x   gnd nfet w={wn}
Xn2 x   b gnd gnd nfet w={wn}
.ends

.subckt nor2 a b out vdd gnd wp=12 wn=3
Xp1 x   a vdd vdd pfet w={wp}
Xp2 out b x   vdd pfet w={wp}
Xn1 out a gnd gnd nfet w={wn}
Xn2 out b gnd gnd nfet w={wn}
.ends

.subckt nor3 a b c out vdd gnd wp=15 wn=4
Xp1 x1  a vdd vdd pfet w={wp}
Xp2 x2  b x1  vdd pfet w={wp}
Xp3 out c x2  vdd pfet w={wp}
Xn1 out a gnd gnd nfet w={wn}
Xn2 out b gnd gnd nfet w={wn}
Xn3 out c gnd gnd nfet w={wn}
.ends

.subckt aoi22 a b c d out vdd gnd wp=16 wn=8
Xp1 x   a vdd vdd pfet w={wp}
Xp2 x   b vdd vdd pfet w={wp}
Xp3 out c x   vdd pfet w={wp}
Xp4 out d x   vdd pfet w={wp}
Xn1 out a y1  gnd nfet w={wn}
Xn2 y1  b gnd gnd nfet w={wn}
Xn3 out c y2  gnd nfet w={wn}
Xn4 y2  d gnd gnd nfet w={wn}
.ends

.subckt cla4_pg a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3
+ g0 GG1 GG2 GG3 PP1 PP2 PP3 p0 p1 p2 p3 pbs0 x1 x2 x3 tb3 vdd gnd
Xnab0 a0 b0 nab0 vdd gnd nand2
Xnab1 a1 b1 nab1 vdd gnd nand2
Xnab2 a2 b2 nab2 vdd gnd nand2
Xnab3 a3 b3 nab3 vdd gnd nand2
Xtb0 a0 b0 tb0 vdd gnd nor2
Xtb1 a1 b1 tb1 vdd gnd nor2
Xtb2 a2 b2 tb2 vdd gnd nor2
Xtb3 a3 b3 tb3 vdd gnd nor2
Xt0 tb0 t0 vdd gnd inv
Xt1 tb1 t1 vdd gnd inv
Xt2 tb2 t2 vdd gnd inv
Xpb0 a0 bb0 ab0 b0 pb0 vdd gnd aoi22
Xpb1 a1 bb1 ab1 b1 pb1 vdd gnd aoi22
Xpb2 a2 bb2 ab2 b2 pb2 vdd gnd aoi22
Xpb3 a3 bb3 ab3 b3 pb3 vdd gnd aoi22
Xp0 pb0 p0 vdd gnd inv wp=14 wn=7
Xp1 pb1 p1 vdd gnd inv wp=14 wn=7
Xp2 pb2 p2 vdd gnd inv wp=14 wn=7
Xp3 pb3 p3 vdd gnd inv wp=14 wn=7
Xps0 p0 pbs0 vdd gnd inv wp=8 wn=4
Xps1 p1 pbs1 vdd gnd inv wp=8 wn=4
Xps2 p2 pbs2 vdd gnd inv wp=8 wn=4
Xps3 p3 pbs3 vdd gnd inv wp=8 wn=4
Xg0 nab0 g0 vdd gnd inv wp=8 wn=4
XGG1 nab1 nab0 GG1 vdd gnd nand2 wp=8 wn=8
XGG2 nab2 nab1 GG2 vdd gnd nand2 wp=8 wn=8
XGG3 nab3 nab2 GG3 vdd gnd nand2 wp=8 wn=8
XPP1 pb1 pb0 PP1 vdd gnd nor2 wp=16 wn=6
XPP2 tb0 pb1 pb2 PP2 vdd gnd nor3 wp=20 wn=6
XPP3 tb1 pb2 pb3 PP3 vdd gnd nor3 wp=20 wn=6
Xx1 p1 tb0 pbs1 t0 x1 vdd gnd aoi22 wp=12 wn=6
Xx2 p2 tb1 pbs2 t1 x2 vdd gnd aoi22 wp=12 wn=6
Xx3 p3 tb2 pbs3 t2 x3 vdd gnd aoi22 wp=12 wn=6
.ends

