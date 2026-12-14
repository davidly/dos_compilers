#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:.. "..\\PPC" MM "/\$N+"
ntvdm -u -r:.. -e:lib=.. "..\\SBLINK" MM
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
