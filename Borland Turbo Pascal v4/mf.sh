#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

rm -f MM.EXE

ntvdm -u -87 -r:. tpc MM "/\$S-" "/\$R-" /B "/\$N+"

ntvdm -u -87 -r:. -c -p MM.EXE
