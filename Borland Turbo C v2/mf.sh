#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use -f87 to generate 8087 instructions.

rm -f MM.EXE MM.OBJ MM.MAP

ntvdm -u -r:. -c tcc -f87 -ls -DDOSTIME -G -O -Z -ms -Iinclude -Llib -r -eMM.EXE MM.C
rm -f MM.OBJ MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
