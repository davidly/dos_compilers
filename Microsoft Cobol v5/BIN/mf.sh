#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The COMP-2 matrices use the floating-point runtime.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.GRP $str.LST $str.MAP

ntvdm -u -r:.. -c -d cobol $str,$str,$str,$str
ntvdm -u -r:.. -h -c "-e:lib=c:\\lib" mcv5link $str,,$str,,nul.def
rm -f $str.OBJ $str.GRP $str.LST $str.MAP

ntvdm -u -87 -r:. -c -m -p $str.EXE
