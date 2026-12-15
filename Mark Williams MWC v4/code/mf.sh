#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The runtime detects the coprocessor when the program runs.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ

ntvdm -u -r:.. "-e:CCHEAD=@C:\\lib\\cc -f -DMWC -VOPT" "..\\bin\\cc" $str.C -lm
rm -f $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
