#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:. -f "-e:include=..\\include,lib=..\\lib" qcl /FPi87 /Gs /Ox /DDOSTIME MM.C
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
