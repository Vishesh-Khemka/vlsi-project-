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

.subckt douts nh h vdd gnd
Xinv nh h vdd gnd inv wp=20 wn=5
Xkp nh h vdd vdd pfet w=3
.ends

.subckt dout nh h vdd gnd
Xinv nh h vdd gnd inv wp=10 wn=3
Xkp  nh h vdd vdd pfet w=3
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

