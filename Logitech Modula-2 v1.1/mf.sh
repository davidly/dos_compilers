#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The linker looks for the coprocessor version of C87REALS under the name REALS.

if [ -e REALS.LNK ]; then echo "Move REALS.LNK aside first." >&2; exit 1; fi
cp "C87REALS.LNK" REALS.LNK
trap 'rm -f REALS.LNK' EXIT
rm -f MM.LOD MM.LNK MM.REF MM.MAP

ntvdm -u -r:. m2 comp MM.MOD /S- /R- /T-
ntvdm -u -r:. m2 link MM
rm -f MM.LNK MM.REF MM.MAP

ntvdm -u -87 -r:. -c -p m2 MM.LOD
