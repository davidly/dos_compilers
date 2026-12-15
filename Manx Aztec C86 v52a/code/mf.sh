#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# This release lacks a built M87.LIB. Use the small-model library from v42b.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e M87.LIB ]; then echo "Move M87.LIB aside first." >&2; exit 1; fi
cp "../../Manx Aztec C86 v42b/LIB/M87.LIB" M87.LIB
trap 'rm -f M87.LIB' EXIT
rm -f $str.EXE $str.O

ntvdm -u -r:.. "-e:include=c:\\include,path=c:\\bin" "..\\bin\\cc" -DAZTEC86 +F +A $str.C
ntvdm -u -r:.. "-e:lib=c:\\lib" "..\\bin\\ln" $str "M87.LIB" "c:\\lib\\libs\\c.lib"
rm -f $str.O

ntvdm -u -87 -r:. -c -p $str.EXE
