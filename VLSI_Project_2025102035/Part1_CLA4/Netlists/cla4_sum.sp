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

.subckt nor2 a b out vdd gnd wp=12 wn=3
Xp1 x   a vdd vdd pfet w={wp}
Xp2 out b x   vdd pfet w={wp}
Xn1 out a gnd gnd nfet w={wn}
Xn2 out b gnd gnd nfet w={wn}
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

