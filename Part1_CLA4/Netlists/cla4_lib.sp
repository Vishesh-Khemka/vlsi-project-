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

.subckt sumaoi h xb nh pb out vdd gnd
Xph x  h  vdd vdd pfet w=8
Xpx x  xb vdd vdd pfet w=24
Xpn out nh x  vdd pfet w=24
Xpp out pb x  vdd pfet w=8
Xnh out h  y1 gnd nfet w=20
Xnx y1  xb gnd gnd nfet w=20
Xnn out nh y2 gnd nfet w=10
Xnp y2  pb gnd gnd nfet w=10
.ends
.subckt douts nh h vdd gnd
Xinv nh h vdd gnd inv wp=20 wn=5
Xkp nh h vdd vdd pfet w=3
.ends
.subckt dout nh h vdd gnd
Xinv nh h vdd gnd inv wp=10 wn=3
Xkp  nh h vdd vdd pfet w=3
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
.subckt cla4_carry c0 phi g0 GG1 GG2 GG3 PP1 PP2 PP3 nh0 nh1 nh2 nh3 h0 h1 h2 vdd gnd
Xpe0 nh0 phi vdd vdd pfet w=16
Xg0n nh0 g0 vge0 gnd nfet w=14
Xc0e nh0 c0 vge0 gnd nfet w=16
Xfe0 vge0 phi gnd gnd nfet w=20
Xd0 nh0 h0 vdd gnd douts
Xpe2 nh2 phi vdd vdd pfet w=16
XGG2n nh2 GG2 vge2 gnd nfet w=8
XPP2n nh2 PP2 mpp2 gnd nfet w=18
Xg0f mpp2 g0 vge2 gnd nfet w=16
Xc0f2 mpp2 c0 vge2 gnd nfet w=18
Xfe2 vge2 phi gnd gnd nfet w=20
Xpm2 mpp2 phi vdd vdd pfet w=3
Xd2 nh2 h2 vdd gnd douts
Xpo0 xb phi vdd vdd pfet w=16
Xpo1 nh1 phi vdd vdd pfet w=16
Xc0o xb c0 vgo1 gnd nfet w=18
XPP1n nh1 PP1 xb gnd nfet w=16
XGG1n nh1 GG1 vgo1 gnd nfet w=8
Xfo1 vgo1 phi gnd gnd nfet w=20
Xd1 nh1 h1 vdd gnd douts
Xpo3 nh3 phi vdd vdd pfet w=16
XGG3n nh3 GG3 vgo3 gnd nfet w=8
XPP3n nh3 PP3 mpp3 gnd nfet w=20
XGG1f mpp3 GG1 vgo3 gnd nfet w=16
XPP1f mpp3 PP1 mpc3 gnd nfet w=22
Xc0f3 mpc3 c0 vgo3 gnd nfet w=24
Xfo3 vgo3 phi gnd gnd nfet w=24
Xpm3 mpp3 phi vdd vdd pfet w=3
Xpc3 mpc3 phi vdd vdd pfet w=3
Xd3 nh3 h3 vdd gnd dout
.ends

.subckt cla4_sum c0 c0b p0 p1 p2 p3 pbs0 x1 x2 x3 h0 h1 h2 nh0 nh1 nh2 nh3 tb3
+ s0 s1 s2 s3 c4 vdd gnd
Xsp1 p1 pbs1 vdd gnd inv wp=8 wn=4
Xsp2 p2 pbs2 vdd gnd inv wp=8 wn=4
Xsp3 p3 pbs3 vdd gnd inv wp=8 wn=4
Xm0 c0 p0 c0b pbs0 s0 vdd gnd aoi22 wp=24 wn=18
Xm1 h0 x1 nh0 pbs1 s1 vdd gnd sumaoi
Xm2 h1 x2 nh1 pbs2 s2 vdd gnd sumaoi
Xm3 h2 x3 nh2 pbs3 s3 vdd gnd sumaoi
Xc4 tb3 nh3 c4 vdd gnd nor2 wp=16 wn=4
.ends
.subckt cla4_sum_simd c0 c0b p0 p1 p2 p3 pbs0 x1 x2 x3 h0 h1 h2 nh0 nh1 nh2 nh3 tb3 mode
+ s0 s1 s2 s3 c4 vdd gnd
Xm0 pbs0 c0 c0b p0 sb0 vdd gnd aoi22 wp=16 wn=8
Xm1 x1 h0 nh0 p1 sb1 vdd gnd aoi22 wp=16 wn=8
Xm2 x2 h1 nh1 p2 sb2 vdd gnd aoi22 wp=16 wn=8
Xm3 x3 h2 nh2 p3 sb3 vdd gnd aoi22 wp=16 wn=8
Xs0 sb0 s0 vdd gnd inv wp=12 wn=6
Xs1 sb1 s1 vdd gnd inv wp=12 wn=6
Xs2 sb2 s2 vdd gnd inv wp=12 wn=6
Xs3 sb3 s3 vdd gnd inv wp=12 wn=6
Xc4 tb3 mode nh3 c4 vdd gnd nor3 wp=18 wn=4
.ends

* 4-bit CLA = P/G + carry + sum   
.subckt cla4 a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3
+ c0 c0b phi s0 s1 s2 s3 c4 vdd gnd
Xpg a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3
+ g0 GG1 GG2 GG3 PP1 PP2 PP3 p0 p1 p2 p3 pbs0 x1 x2 x3 tb3 vdd gnd cla4_pg
Xcy c0 phi g0 GG1 GG2 GG3 PP1 PP2 PP3 nh0 nh1 nh2 nh3 h0 h1 h2 vdd gnd cla4_carry
Xsm c0 c0b p0 p1 p2 p3 pbs0 x1 x2 x3 h0 h1 h2 nh0 nh1 nh2 nh3 tb3
+ s0 s1 s2 s3 c4 vdd gnd cla4_sum
.ends
.subckt cla4_simd a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3
+ c0 c0b phi mode s0 s1 s2 s3 c4 vdd gnd
Xpg a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3
+ g0 GG1 GG2 GG3 PP1 PP2 PP3 p0 p1 p2 p3 pbs0 x1 x2 x3 tb3 vdd gnd cla4_pg
Xcy c0 phi g0 GG1 GG2 GG3 PP1 PP2 PP3 nh0 nh1 nh2 nh3 h0 h1 h2 vdd gnd cla4_carry
Xsm c0 c0b p0 p1 p2 p3 pbs0 x1 x2 x3 h0 h1 h2 nh0 nh1 nh2 nh3 tb3 mode
+ s0 s1 s2 s3 c4 vdd gnd cla4_sum_simd
.ends

.subckt cla4_top a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 c4 q0 q1 q2 q3 qc vdd gnd
Xphi clk phi vdd gnd inv wp=48 wn=24
XIA0 a0 a0n vdd gnd inv
XIA1 a1 a1n vdd gnd inv
XIA2 a2 a2n vdd gnd inv
XIA3 a3 a3n vdd gnd inv
XIB0 b0 b0n vdd gnd inv
XIB1 b1 b1n vdd gnd inv
XIB2 b2 b2n vdd gnd inv
XIB3 b3 b3n vdd gnd inv
XIC  cin cinn vdd gnd inv
XFA0 a0 clk ra0 u1 vdd gnd tspc
XFA1 a1 clk ra1 u2 vdd gnd tspc
XFA2 a2 clk ra2 u3 vdd gnd tspc
XFA3 a3 clk ra3 u4 vdd gnd tspc
XFAB0 a0n clk rab0 u5 vdd gnd tspc
XFAB1 a1n clk rab1 u6 vdd gnd tspc
XFAB2 a2n clk rab2 u7 vdd gnd tspc
XFAB3 a3n clk rab3 u8 vdd gnd tspc
XFB0 b0 clk rb0 u9 vdd gnd tspc
XFB1 b1 clk rb1 u10 vdd gnd tspc
XFB2 b2 clk rb2 u11 vdd gnd tspc
XFB3 b3 clk rb3 u12 vdd gnd tspc
XFBB0 b0n clk rbb0 u13 vdd gnd tspc
XFBB1 b1n clk rbb1 u14 vdd gnd tspc
XFBB2 b2n clk rbb2 u15 vdd gnd tspc
XFBB3 b3n clk rbb3 u16 vdd gnd tspc
XFC  cin  clk rc0  u17 vdd gnd tspc
XFCB cinn clk rc0b u18 vdd gnd tspc
XADD ra0 ra1 ra2 ra3 rab0 rab1 rab2 rab3 rb0 rb1 rb2 rb3 rbb0 rbb1 rbb2 rbb3
+ rc0 rc0b phi s0 s1 s2 s3 c4 vdd gnd cla4
XFS0 s0 clk q0 w0 vdd gnd tspc
XFS1 s1 clk q1 w1 vdd gnd tspc
XFS2 s2 clk q2 w2 vdd gnd tspc
XFS3 s3 clk q3 w3 vdd gnd tspc
XFC4 c4 clk qc w4 vdd gnd tspc
.ends
