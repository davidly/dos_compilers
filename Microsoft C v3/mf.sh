#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

rm -f MM.EXE MM.COD MM.MAP MM.OBJ

ntvdm -u -r:. cl /FPi87 /Ox /DDOSTIME /AS /Gs /Ze /Zp -I inc -I "inc\\sys" -L lib MM.C
ntvdm -u -r:. link "MM,,MM,lib\\slibfp+lib\\slibc+lib\\87"
rm -f MM.COD MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
