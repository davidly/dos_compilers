#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The COMP-2 matrices use the floating-point runtime.

rm -f MM.EXE MM.OBJ MM.GRP MM.LST MM.MAP

ntvdm -u -r:.. -c -d cobol MM,MM,MM,MM
ntvdm -u -r:.. -h -c "-e:lib=c:\\lib" mcv5link MM,,MM,,nul.def
rm -f MM.OBJ MM.GRP MM.LST MM.MAP

ntvdm -u -87 -r:. -c -m -p MM.EXE
