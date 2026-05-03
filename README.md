# ECE530_Proj
ECE530 Project Files

README.md
This file. Please refer it for description of this repo

RESULTS.md
Lists all measured leakage current
CMOS measurements without IVC are listed first
CMOS measurements with bitwise IVC addition and full live signal sweep follows
CNFET measurements without IVC are listed after CMOS
CNFET measurements with bitwise IVC addition and 000010001 live signal input follows

codes_CMOS/
includes all the netlists, state, output, results
each subdirectory contains files without IVC (/Find MLV) and with IVC (/IVC)

codes_CNFET/
same with codes_CMOS/ but with CNFET models

CNFET.lib & PARAMETERS.lib
CNFET models and parameters
