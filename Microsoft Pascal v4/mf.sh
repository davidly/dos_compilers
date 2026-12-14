#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The runtime detects the coprocessor when MM runs.

rm -f MM.EXE MM.OBJ MM.COD MM.LST MM.MAP

ntvdm -u -r:. -c "binb\\pas1" MM,MM,MM,MM
ntvdm -u -r:. -c "binb\\pas2"
ntvdm -u -r:. -c "binb\\pas3"
ntvdm -u -r:. -e:lib=lib -c "binb\\link" MM djldos,MM,MM,,nul.def
rm -f MM.OBJ MM.COD MM.LST MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
