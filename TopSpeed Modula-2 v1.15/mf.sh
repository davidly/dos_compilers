#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The runtime detects the coprocessor when MM runs.

rm -f EXE/MM.EXE OBJ/MM.OBJ

ntvdm -u -r:. m2 /c MM
ntvdm -u -r:. m2 /l MM
rm -f OBJ/MM.OBJ

ntvdm -u -87 -r:. -c -p "EXE\\MM.EXE"
