** Generated for: hspiceD
** Design library name: my530
** Design cell name: test_s27
** Design view name: schematic
.GLOBAL vdd!

** Simulate for 4 microseconds to give the 1600ns period time to complete a few cycles
.TRAN 10e-9 320e-6 START=0.0

.TEMP 25
.OPTION
+    ARTIST=2
+    INGOLD=2
+    PARHIER=LOCAL
+    PSF=2
+    HIER_DELIM=0
+    POST
.INCLUDE "/ext/apps/FreePDK45/ncsu_basekit/models/hspice/hspice_nom.include"

** ========================================
** Standard Cell Library
** ========================================
.subckt NOR a b out
m1 out b net4 net4 PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m0 net4 a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m3 out b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 out a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOR

.subckt NOT in out
m0 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m1 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOT

.subckt OR a b out
xi0 net1 out NOT
xi1 a b net1 NOR
.ends OR

.subckt NAND a b out
m1 net1 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 out a net1 net1 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 out b vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m2 out a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends NAND

.subckt AND a b out
xi0 a b net3 NAND
xi1 net3 out NOT
.ends AND

.subckt DFF clk d q
xi13 net22 net7 NOT
xi7 d net6 NOT
xi6 net2 net8 NOT
xi5 clk net2 NOT
xi17 q net21 net27 NAND
xi16 net26 net27 q NAND
xi12 net22 net11 net15 NAND
xi11 net14 net15 net22 NAND
xi10 d net2 net14 NAND
xi9 net2 net6 net11 NAND
xi15 net22 net8 net26 NAND
xi14 net8 net7 net21 NAND
.ends DFF

.subckt MUX2 d0 d1 q s
xi2 net3 net6 q NAND
xi1 s d1 net6 NAND
xi0 d0 net1 net3 NAND
xi3 s net1 NOT
.ends MUX2

** ========================================
** s27 Core Logic with IVC MUXes
** ========================================
xnor2_2 g1 g7 g12 NOR
xnor2_0 g11 g14 g10 NOR
xnor2_1 g5 g9 g11 NOR
xnor2_3 g12 g2 g13 NOR
xnot_0 g0 g14 NOT
xnot_1 g11 y NOT
xor2_1 g3 g8 g16 OR
xor2_0 g12 g8 g15 OR
xand2_0 g6 g14 g8 AND
xnand2_0 g15 g16 g9 NAND
xdff_1 _net0 g11 g6 DFF
xdff_2 _net0 g13 g7 DFF
xdff_0 _net0 g10 g5 DFF

** The Input Vector Control MUXes
xi17 0 clk _net0 on MUX2
xi16 vdd! d g0 on MUX2
xi15 0 c g3 on MUX2
xi14 vdd! b g2 on MUX2
xi13 0 a g1 on MUX2

** initial conditions
.IC V(g5)=0 V(g6)=0 V(g7)=0 

** stimulus
v0 vdd! 0 DC=1.1

** load cap
c_y y 0 1e-15

** vectors
v_clk clk 0 PULSE 0 1.1 10e-9 10e-9 10e-9 9.98e-6 20e-6
v_d d 0 PULSE 0 1.1 20e-6 10e-9 10e-9 19.98e-6 40e-6
v_c c 0 PULSE 0 1.1 40e-6 10e-9 10e-9 39.98e-6 80e-6
v_b b 0 PULSE 0 1.1 80e-6 10e-9 10e-9 79.98e-6 160e-6
v_a a 0 PULSE 0 1.1 160e-6 10e-9 10e-9 159.98e-6 320e-6

.MEASURE TRAN leak_00000 AVG I(v0) FROM=8u TO=9.5u
.MEASURE TRAN leak_00001 AVG I(v0) FROM=18u TO=19.5u
.MEASURE TRAN leak_00010 AVG I(v0) FROM=28u TO=29.5u
.MEASURE TRAN leak_00011 AVG I(v0) FROM=38u TO=39.5u
.MEASURE TRAN leak_00100 AVG I(v0) FROM=48u TO=49.5u
.MEASURE TRAN leak_00101 AVG I(v0) FROM=58u TO=59.5u
.MEASURE TRAN leak_00110 AVG I(v0) FROM=68u TO=69.5u
.MEASURE TRAN leak_00111 AVG I(v0) FROM=78u TO=79.5u
.MEASURE TRAN leak_01000 AVG I(v0) FROM=88u TO=89.5u
.MEASURE TRAN leak_01001 AVG I(v0) FROM=98u TO=99.5u
.MEASURE TRAN leak_01010 AVG I(v0) FROM=108u TO=109.5u
.MEASURE TRAN leak_01011 AVG I(v0) FROM=118u TO=119.5u
.MEASURE TRAN leak_01100 AVG I(v0) FROM=128u TO=129.5u
.MEASURE TRAN leak_01101 AVG I(v0) FROM=138u TO=139.5u
.MEASURE TRAN leak_01110 AVG I(v0) FROM=148u TO=149.5u
.MEASURE TRAN leak_01111 AVG I(v0) FROM=158u TO=159.5u
.MEASURE TRAN leak_10000 AVG I(v0) FROM=168u TO=169.5u
.MEASURE TRAN leak_10001 AVG I(v0) FROM=178u TO=179.5u
.MEASURE TRAN leak_10010 AVG I(v0) FROM=188u TO=189.5u
.MEASURE TRAN leak_10011 AVG I(v0) FROM=198u TO=199.5u
.MEASURE TRAN leak_10100 AVG I(v0) FROM=208u TO=209.5u
.MEASURE TRAN leak_10101 AVG I(v0) FROM=218u TO=219.5u
.MEASURE TRAN leak_10110 AVG I(v0) FROM=228u TO=229.5u
.MEASURE TRAN leak_10111 AVG I(v0) FROM=238u TO=239.5u
.MEASURE TRAN leak_11000 AVG I(v0) FROM=248u TO=249.5u
.MEASURE TRAN leak_11001 AVG I(v0) FROM=258u TO=259.5u
.MEASURE TRAN leak_11010 AVG I(v0) FROM=268u TO=269.5u
.MEASURE TRAN leak_11011 AVG I(v0) FROM=278u TO=279.5u
.MEASURE TRAN leak_11100 AVG I(v0) FROM=288u TO=289.5u
.MEASURE TRAN leak_11101 AVG I(v0) FROM=298u TO=299.5u
.MEASURE TRAN leak_11110 AVG I(v0) FROM=308u TO=309.5u
.MEASURE TRAN leak_11111 AVG I(v0) FROM=318u TO=319.5u

.END
