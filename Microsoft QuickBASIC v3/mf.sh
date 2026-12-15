#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use QB87 for hardware floating point. The compiler itself needs the coprocessor.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c QB87.EXE "$str.BAS/O;"
ntvdm -u -r:. -c LINK.EXE "$str,,$str,,,;"
rm -f $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
