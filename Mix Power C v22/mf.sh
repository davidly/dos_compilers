#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use /f7 for 8087 floating point.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.MIX

ntvdm -u -r:. pc -f /c /ms /dpowerc /dDOSTIME /j /f7 /q $str.C
ntvdm -u -r:. pcl $str
rm -f $str.MIX

ntvdm -u -87 -r:. -c -p $str.EXE
