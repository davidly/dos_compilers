#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Put 8087ONLY before the partial Fortran runtime.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.COD $str.LST $str.MAP

ntvdm -u -r:. FOR1 "$str.FOR,,,;"
ntvdm -u -r:. FOR2
ntvdm -u -r:. FOR3
ntvdm -u -r:. LINK $str,,,8087only.lib+partial.lib+dos20.lib
rm -f $str.OBJ $str.COD $str.LST $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
