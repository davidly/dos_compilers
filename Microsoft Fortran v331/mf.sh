#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Search 8087.LIB before the standard Fortran runtime.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.LST $str.MAP $str.OBJ $str.COD

ntvdm -u -r:. for1 $str,$str,$str,$str
ntvdm -u -r:. pas2
ntvdm -u -r:. pas3
ntvdm -u -r:. -e:LIB=libs -f link $str,$str,$str,8087.lib+fortran.lib+cexec.lib
rm -f $str.LST $str.MAP $str.OBJ $str.COD

ntvdm -u -87 -r:. -c -p $str.EXE
