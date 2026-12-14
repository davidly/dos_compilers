#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Search the C87 library first for REAL operations.

rm -f MM.EXE MM.MAP MM.OBJ

ntvdm -u -f -r:. "-e:m2sym=m2lib\\sym" "m2exe\\M2C.EXE" MM
ntvdm -u -h -f -r:. "-e:lib=m2lib\\lib" link MM,,,c87lib m2lib "m2rts.lib;"
rm -f MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
