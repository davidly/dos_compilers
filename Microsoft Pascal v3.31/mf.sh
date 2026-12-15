#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Search 8087.LIB before the standard Pascal runtime.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.COD $str.LST $str.MAP $str.OBJ

ntvdm -u -r:. -c pas1 $str,$str,$str,$str
ntvdm -u -r:. -c pas2
ntvdm -u -r:. -c pas3
ntvdm -u -r:. -c link $str djldos,,,8087.lib+pascal.lib+cexec.lib
rm -f $str.COD $str.LST $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
