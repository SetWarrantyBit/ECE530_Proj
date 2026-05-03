** Generated for: hspiceD
** Generated on: Apr 16 14:09:52 2026
** Design library name: my530
** Design cell name: test_OR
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
** Cell name: NOT
** View name: schematic
.subckt NOT in out
m0 out in vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=18.9e-15 AS=18.9e-15 PD=390e-9 PS=390e-9 M=1
m1 out in 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOT
** End of subcircuit definition.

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
** Cell name: OR
** View name: schematic
.subckt OR a b out
xi0 net1 out NOT
xi1 a b net1 NOR
.ends OR
** End of subcircuit definition.

** Library name: my530
** Cell name: test_OR
** View name: schematic
xi6 net1 net4 net2 OR
v0 vdd! 0 DC=1.1
c0 net2 0 1e-15
v1 net1 0 PULSE 0 1.1 0 1e-9 1e-9 99e-9 200e-9
v2 net4 0 PULSE 0 1 0 1e-9 1e-9 199e-9 400e-9
.END
