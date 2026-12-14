#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use -f87 to generate 8087 instructions.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:. tcc -f87 -mm -G -O -DDOSTIME -Z -N- MM.C
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
