#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The REAL operations in this compiler require an 8087.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.LOD $str.LNK $str.REF $str.MAP

ntvdm -u -r:. m2 comp $str.MOD /S- /R- /T-
ntvdm -u -r:. m2 link $str
rm -f $str.LNK $str.REF $str.MAP

ntvdm -u -87 -r:. -c -p m2 $str.LOD
