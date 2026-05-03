** Generated for: hspiceD
** Generated on: Apr 16 14:23:50 2026
** Design library name: my530
** Design cell name: test_MUX2
** Design view name: schematic
.GLOBAL vdd!

.TRAN 1e-9 800e-9 START=0.0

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
** Cell name: NOT
** View name: schematic
.subckt NOT in out
m0 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m1 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOT
** End of subcircuit definition.

** Library name: my530
** Cell name: MUX2 Core
** View name: schematic
xi2 net3 net6 q NAND
xi1 s d1 net6 NAND
xi0 d0 net1 net3 NAND
xi3 s net1 NOT

** ========================================
** Testbench Stimulus
** ========================================
v0 vdd! 0 DC=1.1

** Load Capacitor (1fF)
c_q q 0 1e-15

** Input Signals
** D0 toggles fast (100ns period), D1 toggles slower (200ns period)
v_d0 d0 0 PULSE 0 1.1 0 1e-9 1e-9 49e-9 100e-9
v_d1 d1 0 PULSE 0 1.1 0 1e-9 1e-9 99e-9 200e-9

** Select (S) toggles the slowest (400ns period)
** This way, you can clearly see the output (q) match D0 for the first half, and D1 for the second half.
v_s s 0 PULSE 0 1.1 0 1e-9 1e-9 199e-9 400e-9
.END
