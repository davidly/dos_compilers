#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Put 8087ONLY before the partial Fortran runtime.

rm -f MM.EXE MM.OBJ MM.COD MM.LST MM.MAP

ntvdm -u -r:. FOR1 "MM.FOR,,,;"
ntvdm -u -r:. FOR2
ntvdm -u -r:. FOR3
ntvdm -u -r:. LINK MM,,,8087only.lib+partial.lib+dos20.lib
rm -f MM.OBJ MM.COD MM.LST MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
