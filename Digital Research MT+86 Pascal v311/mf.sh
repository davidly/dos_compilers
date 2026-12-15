#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Link 87REALS in place of FPREALS.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.ERR $str.R86

ntvdm -u -r:. mt86 $str
ntvdm -u -r:. linkmt $str paslib.r86 87reals.r86
rm -f $str.ERR $str.R86

ntvdm -u -87 -r:. -c -p $str.EXE
