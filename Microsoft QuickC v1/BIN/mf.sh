#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use /FPi with the supplied runtime and enable the 8087 at run time.

rm -f MM.EXE MM.OBJ MM.MAP

ntvdm -u -r:. -c qcl /FPi /DDOSTIME "/I..\\include" /AS /Ox /Gs /c MM.C
ntvdm -u -r:. -c link "MM,,MM,..\\lib\\slibce+..\\lib\\87"
rm -f MM.OBJ MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
