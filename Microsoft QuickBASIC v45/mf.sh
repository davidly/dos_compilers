#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The runtime detects the coprocessor when MM runs.

rm -f MM.EXE MM.LST MM.MAP MM.OBJ

ntvdm -u -r:. -c bc MM.BAS MM.OBJ MM.LST /O
ntvdm -u -r:. -c link "MM,,MM,,,;"
rm -f MM.LST MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
