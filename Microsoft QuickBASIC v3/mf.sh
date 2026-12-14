#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use QB87 for hardware floating point. The compiler itself needs the coprocessor.

rm -f MM.EXE MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c QB87.EXE "MM.BAS/O;"
ntvdm -u -r:. -c LINK.EXE "MM,,MM,,,;"
rm -f MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
