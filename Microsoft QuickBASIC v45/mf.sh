#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The runtime detects the coprocessor when the program runs.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.LST $str.MAP $str.OBJ

ntvdm -u -r:. -c bc $str.BAS $str.OBJ $str.LST /O
ntvdm -u -r:. -c link "$str,,$str,,,;"
rm -f $str.LST $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
