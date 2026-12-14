#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Search 8087.LIB before the standard Pascal runtime.

rm -f MM.EXE MM.COD MM.LST MM.MAP MM.OBJ

ntvdm -u -r:. -c pas1 MM,MM,MM,MM
ntvdm -u -r:. -c pas2
ntvdm -u -r:. -c pas3
ntvdm -u -r:. -c link MM djldos,,,8087.lib+pascal.lib+cexec.lib
rm -f MM.COD MM.LST MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
