#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The runtime detects the coprocessor when MM runs.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:.. "-e:CCHEAD=@C:\\lib\\cc -f -DMWC -VOPT" "..\\bin\\cc" MM.C -lm
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
