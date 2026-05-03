** Generated for: hspiceD
** Generated on: Apr 16 13:50:27 2026
** Design library name: my530
** Design cell name: test_DFF
** Design view name: schematic
.GLOBAL vdd!

.TRAN 1e-9 500e-9 START=0.0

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
** Cell name: NOT
** View name: schematic
.subckt NOT in out
m0 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m1 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOT
** End of subcircuit definition.

** Library name: my530
** Cell name: NAND
** View name: schematic
.subckt NAND a b out
m1 net1 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 out a net1 net1 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 out b vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m2 out a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
.ends NAND
** End of subcircuit definition.

** Library name: my530
** Cell name: DFF Core (Instantiated directly)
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

** VDD Power Supply (1.1V)
v0 vdd! 0 DC=1.1

** Output Load Capacitor (1fF)
c0 q 0 1e-15

** Clock Signal: 100ns period, 50% duty cycle
vclk clk 0 PULSE 0 1.1 0 1e-9 1e-9 49e-9 100e-9

** Data Signal: 240ns period, offset by 20ns to show clear edge capture
vd d 0 PULSE 0 1.1 20e-9 1e-9 1e-9 119e-9 240e-9

.END
