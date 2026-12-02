.subckt carry_gate c4 modeb cin1 cin1b vdd gnd
Xnda c4 modeb cin1b vdd gnd nand2 wp=8 wn=8
Xndb c4 modeb cin1b vdd gnd nand2 wp=8 wn=8
Xiva cin1b cin1 vdd gnd inv wp=24 wn=12
Xivb cin1b cin1 vdd gnd inv wp=24 wn=12
.ends

.subckt carry_direct c4 cin1 cin1b vdd gnd
Xiv c4 cin1b vdd gnd inv wp=24 wn=12
Rw c4 cin1 0.001
.ends

.subckt simd8_top a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode clk
+ s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 q0 q1 q2 q3 q4 q5 q6 q7 qc4 qc8 vdd gnd
Xphi0 clk phi0 vdd gnd inv wp=48 wn=24
Xphi1 clk phi1 vdd gnd inv wp=48 wn=24
XIA0 a0 a0n vdd gnd inv
XIA1 a1 a1n vdd gnd inv
XIA2 a2 a2n vdd gnd inv
XIA3 a3 a3n vdd gnd inv
XIA4 a4 a4n vdd gnd inv
XIA5 a5 a5n vdd gnd inv
XIA6 a6 a6n vdd gnd inv
XIA7 a7 a7n vdd gnd inv
XIB0 b0 b0n vdd gnd inv
XIB1 b1 b1n vdd gnd inv
XIB2 b2 b2n vdd gnd inv
XIB3 b3 b3n vdd gnd inv
XIB4 b4 b4n vdd gnd inv
XIB5 b5 b5n vdd gnd inv
XIB6 b6 b6n vdd gnd inv
XIB7 b7 b7n vdd gnd inv
XIC  cin cinn vdd gnd inv
XFA0 a0 clk ra0 u1 vdd gnd tspc
XFA1 a1 clk ra1 u2 vdd gnd tspc
XFA2 a2 clk ra2 u3 vdd gnd tspc
XFA3 a3 clk ra3 u4 vdd gnd tspc
XFA4 a4 clk ra4 u5 vdd gnd tspc
XFA5 a5 clk ra5 u6 vdd gnd tspc
XFA6 a6 clk ra6 u7 vdd gnd tspc
XFA7 a7 clk ra7 u8 vdd gnd tspc
XFAB0 a0n clk rab0 u9 vdd gnd tspc
XFAB1 a1n clk rab1 u10 vdd gnd tspc
XFAB2 a2n clk rab2 u11 vdd gnd tspc
XFAB3 a3n clk rab3 u12 vdd gnd tspc
XFAB4 a4n clk rab4 u13 vdd gnd tspc
XFAB5 a5n clk rab5 u14 vdd gnd tspc
XFAB6 a6n clk rab6 u15 vdd gnd tspc
XFAB7 a7n clk rab7 u16 vdd gnd tspc
XFB0 b0 clk rb0 u17 vdd gnd tspc
XFB1 b1 clk rb1 u18 vdd gnd tspc
XFB2 b2 clk rb2 u19 vdd gnd tspc
XFB3 b3 clk rb3 u20 vdd gnd tspc
XFB4 b4 clk rb4 u21 vdd gnd tspc
XFB5 b5 clk rb5 u22 vdd gnd tspc
XFB6 b6 clk rb6 u23 vdd gnd tspc
XFB7 b7 clk rb7 u24 vdd gnd tspc
XFBB0 b0n clk rbb0 u25 vdd gnd tspc
XFBB1 b1n clk rbb1 u26 vdd gnd tspc
XFBB2 b2n clk rbb2 u27 vdd gnd tspc
XFBB3 b3n clk rbb3 u28 vdd gnd tspc
XFBB4 b4n clk rbb4 u29 vdd gnd tspc
XFBB5 b5n clk rbb5 u30 vdd gnd tspc
XFBB6 b6n clk rbb6 u31 vdd gnd tspc
XFBB7 b7n clk rbb7 u32 vdd gnd tspc
XFC  cin  clk rc0  u33 vdd gnd tspc
XFCB cinn clk rc0b u34 vdd gnd tspc
XFM  mode clk rmode rmodeb vdd gnd tspc
XCLA0 ra0 ra1 ra2 ra3 rab0 rab1 rab2 rab3 rb0 rb1 rb2 rb3 rbb0 rbb1 rbb2 rbb3
+ rc0 rc0b phi0 s0 s1 s2 s3 c4 vdd gnd cla4
XGATE c4 rmodeb cin1 cin1b vdd gnd carry_gate
XCLA1 ra4 ra5 ra6 ra7 rab4 rab5 rab6 rab7 rb4 rb5 rb6 rb7 rbb4 rbb5 rbb6 rbb7
+ cin1 cin1b phi1 s4 s5 s6 s7 c8 vdd gnd cla4
XFS0 s0 clk q0 w0 vdd gnd tspc
XFS1 s1 clk q1 w1 vdd gnd tspc
XFS2 s2 clk q2 w2 vdd gnd tspc
XFS3 s3 clk q3 w3 vdd gnd tspc
XFS4 s4 clk q4 w4 vdd gnd tspc
XFS5 s5 clk q5 w5 vdd gnd tspc
XFS6 s6 clk q6 w6 vdd gnd tspc
XFS7 s7 clk q7 w7 vdd gnd tspc
XFC4 c4 clk qc4 w8 vdd gnd tspc
XFC8 c8 clk qc8 w9 vdd gnd tspc
.ends
.subckt base8_top a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode clk
+ s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 q0 q1 q2 q3 q4 q5 q6 q7 qc4 qc8 vdd gnd
Xphi0 clk phi0 vdd gnd inv wp=48 wn=24
Xphi1 clk phi1 vdd gnd inv wp=48 wn=24
XIA0 a0 a0n vdd gnd inv
XIA1 a1 a1n vdd gnd inv
XIA2 a2 a2n vdd gnd inv
XIA3 a3 a3n vdd gnd inv
XIA4 a4 a4n vdd gnd inv
XIA5 a5 a5n vdd gnd inv
XIA6 a6 a6n vdd gnd inv
XIA7 a7 a7n vdd gnd inv
XIB0 b0 b0n vdd gnd inv
XIB1 b1 b1n vdd gnd inv
XIB2 b2 b2n vdd gnd inv
XIB3 b3 b3n vdd gnd inv
XIB4 b4 b4n vdd gnd inv
XIB5 b5 b5n vdd gnd inv
XIB6 b6 b6n vdd gnd inv
XIB7 b7 b7n vdd gnd inv
XIC  cin cinn vdd gnd inv
XFA0 a0 clk ra0 u1 vdd gnd tspc
XFA1 a1 clk ra1 u2 vdd gnd tspc
XFA2 a2 clk ra2 u3 vdd gnd tspc
XFA3 a3 clk ra3 u4 vdd gnd tspc
XFA4 a4 clk ra4 u5 vdd gnd tspc
XFA5 a5 clk ra5 u6 vdd gnd tspc
XFA6 a6 clk ra6 u7 vdd gnd tspc
XFA7 a7 clk ra7 u8 vdd gnd tspc
XFAB0 a0n clk rab0 u9 vdd gnd tspc
XFAB1 a1n clk rab1 u10 vdd gnd tspc
XFAB2 a2n clk rab2 u11 vdd gnd tspc
XFAB3 a3n clk rab3 u12 vdd gnd tspc
XFAB4 a4n clk rab4 u13 vdd gnd tspc
XFAB5 a5n clk rab5 u14 vdd gnd tspc
XFAB6 a6n clk rab6 u15 vdd gnd tspc
XFAB7 a7n clk rab7 u16 vdd gnd tspc
XFB0 b0 clk rb0 u17 vdd gnd tspc
XFB1 b1 clk rb1 u18 vdd gnd tspc
XFB2 b2 clk rb2 u19 vdd gnd tspc
XFB3 b3 clk rb3 u20 vdd gnd tspc
XFB4 b4 clk rb4 u21 vdd gnd tspc
XFB5 b5 clk rb5 u22 vdd gnd tspc
XFB6 b6 clk rb6 u23 vdd gnd tspc
XFB7 b7 clk rb7 u24 vdd gnd tspc
XFBB0 b0n clk rbb0 u25 vdd gnd tspc
XFBB1 b1n clk rbb1 u26 vdd gnd tspc
XFBB2 b2n clk rbb2 u27 vdd gnd tspc
XFBB3 b3n clk rbb3 u28 vdd gnd tspc
XFBB4 b4n clk rbb4 u29 vdd gnd tspc
XFBB5 b5n clk rbb5 u30 vdd gnd tspc
XFBB6 b6n clk rbb6 u31 vdd gnd tspc
XFBB7 b7n clk rbb7 u32 vdd gnd tspc
XFC  cin  clk rc0  u33 vdd gnd tspc
XFCB cinn clk rc0b u34 vdd gnd tspc
XCLA0 ra0 ra1 ra2 ra3 rab0 rab1 rab2 rab3 rb0 rb1 rb2 rb3 rbb0 rbb1 rbb2 rbb3
+ rc0 rc0b phi0 s0 s1 s2 s3 c4 vdd gnd cla4
XLINK c4 cin1 cin1b vdd gnd carry_direct
XCLA1 ra4 ra5 ra6 ra7 rab4 rab5 rab6 rab7 rb4 rb5 rb6 rb7 rbb4 rbb5 rbb6 rbb7
+ cin1 cin1b phi1 s4 s5 s6 s7 c8 vdd gnd cla4
XFS0 s0 clk q0 w0 vdd gnd tspc
XFS1 s1 clk q1 w1 vdd gnd tspc
XFS2 s2 clk q2 w2 vdd gnd tspc
XFS3 s3 clk q3 w3 vdd gnd tspc
XFS4 s4 clk q4 w4 vdd gnd tspc
XFS5 s5 clk q5 w5 vdd gnd tspc
XFS6 s6 clk q6 w6 vdd gnd tspc
XFS7 s7 clk q7 w7 vdd gnd tspc
XFC4 c4 clk qc4 w8 vdd gnd tspc
XFC8 c8 clk qc8 w9 vdd gnd tspc
.ends
