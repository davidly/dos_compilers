#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# LCS detects the coprocessor at runtime. Run the compiler passes separately.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.MAP $str.Q

ntvdm -u -r:. LC1 $str -ms
ntvdm -u -r:. LC2 $str
ntvdm -u -r:. LINK CS.OBJ $str.OBJ,$str,,LCS.LIB
rm -f $str.OBJ $str.MAP $str.Q

ntvdm -u -87 -r:. -c -p $str.EXE
