#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# LCS detects the coprocessor at runtime. Run the compiler passes separately.

rm -f MM.EXE MM.OBJ MM.MAP MM.Q

ntvdm -u -r:. LC1 MM -ms
ntvdm -u -r:. LC2 MM
ntvdm -u -r:. LINK CS.OBJ MM.OBJ,MM,,LCS.LIB
rm -f MM.OBJ MM.MAP MM.Q

ntvdm -u -87 -r:. -c -p MM.EXE
