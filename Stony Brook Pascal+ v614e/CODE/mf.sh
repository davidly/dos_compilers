#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ

ntvdm -u -r:.. "..\\PPC" $str "/\$N+"
ntvdm -u -r:.. -e:lib=.. "..\\SBLINK" $str
rm -f $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
