#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

rm -f MM.EXE MM.MAP

ntvdm -u -r:.. TPC.EXE MM.PAS "-\$S-" -GD "/\$N+" "/\$E-"
rm -f MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
