** Generated for: hspiceD
** Generated on: Apr 16 13:26:39 2026
** Design library name: my530
** Design cell name: test_AND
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
** Cell name: AND
** View name: schematic
.subckt AND a b out
xi0 a b net3 NAND
xi1 net3 out NOT
.ends AND
** End of subcircuit definition.

** Library name: my530
** Cell name: test_AND
** View name: schematic
xi3 net1 net4 net2 AND
v0 vdd! 0 DC=1.1
c0 net2 0 1e-15
v2 net4 0 PULSE 0 1 0 1e-9 1e-9 199e-9 400e-9
v1 net1 0 PULSE 0 1.1 0 1e-9 1e-9 99e-9 200e-9
.END
