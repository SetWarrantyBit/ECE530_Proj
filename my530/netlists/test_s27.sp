** Generated for: hspiceD
** Design library name: my530
** Design cell name: test_s27
** Design view name: schematic
.GLOBAL vdd!

** Simulate for 4 microseconds to give the 1600ns period time to complete a few cycles
.TRAN 1e-9 4000e-9 START=0.0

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
.subckt NOR a b out
m1 out b net4 net4 PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m0 net4 a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m3 out b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 out a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOR

** Library name: my530
** Cell name: NOT
.subckt NOT in out
m0 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m1 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOT

** Library name: my530
** Cell name: OR
.subckt OR a b out
xi0 net1 out NOT
xi1 a b net1 NOR
.ends OR

** Library name: my530
** Cell name: NAND
.subckt NAND a b out
m1 net1 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 out a net1 net1 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 out b vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m2 out a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends NAND

** Library name: my530
** Cell name: AND
.subckt AND a b out
xi0 a b net3 NAND
xi1 net3 out NOT
.ends AND

** Library name: my530
** Cell name: DFF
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


** s27
xnor2_2 a g7 g12 NOR
xnor2_0 g11 g14 g10 NOR
xnor2_1 g5 g9 g11 NOR
xnor2_3 g12 b g13 NOR
xnot_0 d g14 NOT
xnot_1 g11 y NOT
xor2_1 c g8 g16 OR
xor2_0 g12 g8 g15 OR
xand2_0 g6 g14 g8 AND
xnand2_0 g15 g16 g9 NAND
xdff_1 clk g11 g6 DFF
xdff_2 clk g13 g7 DFF
xdff_0 clk g10 g5 DFF

** stimulus
v0 vdd! 0 DC=1.1

** load cap
c_y y 0 1e-15

** clk T=100n
v_clk clk 0 PULSE 0 1.1 0 1e-9 1e-9 49e-9 100e-9

** input
** offset = 20n
v_a a 0 PULSE 0 1.1 20e-9 1e-9 1e-9 99e-9 200e-9
v_b b 0 PULSE 0 1.1 20e-9 1e-9 1e-9 199e-9 400e-9
v_c c 0 PULSE 0 1.1 20e-9 1e-9 1e-9 399e-9 800e-9
v_d d 0 PULSE 0 1.1 20e-9 1e-9 1e-9 799e-9 1600e-9

.END
