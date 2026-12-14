#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Link FORTRAN.L87 instead of the emulator library.

rm -f MM.EXE MM.LST MM.MAP MM.OBJ MM.COD

ntvdm -u -r:. FOR1 MM,MM,MM,MM
ntvdm -u -r:. PAS2
ntvdm -u -r:. PAS3
ntvdm -u -r:. -f LINK MM,MM,MM,FORTRAN.L87
rm -f MM.LST MM.MAP MM.OBJ MM.COD

ntvdm -u -87 -r:. -c -p MM.EXE
