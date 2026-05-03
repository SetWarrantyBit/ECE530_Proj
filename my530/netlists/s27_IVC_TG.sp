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

** Library name: my530
** Cell name: NOR
** View name: schematic
.subckt NOR a b out
m1 out b net4 net4 PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m0 net4 a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m3 out b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 out a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOR
** End of subcircuit definition.

** Library name: my530
** Cell name: NOT
** View name: schematic
.subckt NOT in out
m0 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends NOT
** End of subcircuit definition.

** Library name: my530
** Cell name: NAND2
** View name: schematic
.subckt NAND2 a b out
m1 net1 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 out a net1 net1 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 out b vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m2 out a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends NAND2
** End of subcircuit definition.

** Library name: my530
** Cell name: DFF
** View name: schematic
.subckt DFF clk d q notq
xi12 net3 net2 NOT
xi6 d net5 NOT
xi7 clk net1 NOT
xi8 net1 net4 NOT
xi13 net3 net4 net9 NAND2
xi11 net9 notq q NAND2
xi10 net4 net2 net10 NAND2
xi0 d net1 net7 NAND2
xi1 net7 net6 net3 NAND2
xi2 net1 net5 net8 NAND2
xi9 q net10 notq NAND2
xi3 net3 net8 net6 NAND2
.ends DFF
** End of subcircuit definition.

** Library name: my530
** Cell name: OR
** View name: schematic
.subckt OR a b out
xi0 net2 out NOT
xi1 a b net2 NOR
.ends OR
** End of subcircuit definition.

** Library name: my530
** Cell name: MUX2
** View name: schematic
.subckt MUX2 d off on q vec
m1 d on q q NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 vec off q q NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 q off d d PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m2 q on vec vec PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends MUX2
** End of subcircuit definition.

** Library name: my530
** Cell name: and2
** View name: schematic
.subckt and2 a b out
xnot net3 out NOT
xnand a b net3 NAND2
.ends and2
** End of subcircuit definition.

** Library name: my530
** Cell name: s27_IVC
** View name: schematic
xnor2_2 g1 g7 g12 NOR
xnor2_0 g11 g14 g10 NOR
xnor2_1 g5 g9 g11 NOR
xnor2_3 g12 g2 g13 NOR
xi32 _net0 g11 g6 net3 DFF
xi31 _net0 g13 g7 net2 DFF
xi30 _net0 g10 g5 net1 DFF
xor2_1 g3 g8 g16 OR
xor2_0 g12 g8 g15 OR
c2 net3 0 1e-15
c1 net2 0 1e-15
c0 net1 0 1e-15
xi29 g15 g16 g9 NAND2
xi27 on net15 NOT
xi26 g0 g14 NOT
xi25 g11 y NOT
xi24 clk net15 on _net0 0 MUX2
xi23 d net15 on g0 vdd! MUX2
xi22 c net15 on g3 0 MUX2
xi21 b net15 on g2 vdd! MUX2
xi20 a net15 on g1 0 MUX2
xi28 g6 g14 g8 and2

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
