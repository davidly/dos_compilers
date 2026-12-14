#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Compile the floating-point version with -f.

rm -f MM.EXE MM.MAP MM.OBJ

ntvdm -u -r:.. "-e:path=c:\\bin,lib=c:\\lib" "..\\bin\\ztc" MM.C "-Ic:\\include" -ms -f -c -DDOSTIME
ntvdm -u -r:.. "-e:path=c:\\bin,lib=c:\\lib" "..\\bin\\blink" ct+MM, MM, MM, ZLs.LIB /noi "/m;"
rm -f MM.MAP MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
