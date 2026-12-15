#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The runtime detects the coprocessor when the program runs.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.COD $str.LST $str.MAP

ntvdm -u -r:. -c "binb\\pas1" $str,$str,$str,$str
ntvdm -u -r:. -c "binb\\pas2"
ntvdm -u -r:. -c "binb\\pas3"
ntvdm -u -r:. -e:lib=lib -c "binb\\link" $str djldos,$str,$str,,nul.def
rm -f $str.OBJ $str.COD $str.LST $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
