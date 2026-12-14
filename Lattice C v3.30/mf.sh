#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Put the NDP library before the standard math library.

rm -f MM.EXE MM.OBJ MM.MAP

ntvdm -u -r:. -e:INCLUDE=. LC -ms -v -g MM.C
ntvdm -u -r:. LINK "S\\C.OBJ" "MM.OBJ,MM,,S\\NDP.LIB+S\\LCM.LIB+S\\LC.LIB+LAPI.LIB"
rm -f MM.OBJ MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
