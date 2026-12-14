#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The REAL operations in this compiler require an 8087.

rm -f MM.LOD MM.LNK MM.REF MM.MAP

ntvdm -u -r:. m2 comp MM.MOD /S- /R- /T-
ntvdm -u -r:. m2 link MM
rm -f MM.LNK MM.REF MM.MAP

ntvdm -u -87 -r:. -c -p m2 MM.LOD
