#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.MAP

ntvdm -u -r:.. TPC.EXE $str.PAS "-\$S-" -GD "/\$N+" "/\$E-"
rm -f $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
