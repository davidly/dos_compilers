#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Put the NDP library before the standard math library.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.MAP

ntvdm -u -r:. -e:INCLUDE=. LC -ms -v -g $str.C
ntvdm -u -r:. LINK "S\\C.OBJ" "$str.OBJ,$str,,S\\NDP.LIB+S\\LCM.LIB+S\\LC.LIB+LAPI.LIB"
rm -f $str.OBJ $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
