#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Generate hardware floating point with /F and select FLOAT87 with /F3.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.JRL $str.PRN $str.SYM

ntvdm -u -r:. janus $str /F /L /O1
ntvdm -u -r:. optimize $str
ntvdm -u -r:. jlink $str /F3 /O1
rm -f $str.JRL $str.PRN $str.SYM

ntvdm -u -87 -r:. -c -p $str.EXE
