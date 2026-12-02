* Q9 test variant of the SCHEMATIC cla4_top (C0 registers' outputs disconnected; rc0, rc0b are pins)
.subckt cla4_top_q9 a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 c4 q0 q1 q2 q3 qc vdd gnd rc0 rc0b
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
XFC cin clk rc0_reg_unused u17 vdd gnd tspc
XFCB cinn clk rc0b_reg_unused u18 vdd gnd tspc
XADD ra0 ra1 ra2 ra3 rab0 rab1 rab2 rab3 rb0 rb1 rb2 rb3 rbb0 rbb1 rbb2 rbb3  rc0 rc0b phi s0 s1 s2 s3 c4 vdd gnd cla4
XFS0 s0 clk q0 w0 vdd gnd tspc
XFS1 s1 clk q1 w1 vdd gnd tspc
XFS2 s2 clk q2 w2 vdd gnd tspc
XFS3 s3 clk q3 w3 vdd gnd tspc
XFC4 c4 clk qc w4 vdd gnd tspc
.ends
