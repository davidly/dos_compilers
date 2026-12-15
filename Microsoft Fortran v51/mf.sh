#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ

ntvdm -u -r:. "-e:include=include,init=bin,path=bin;binb,lib=lib,tmp=tmp" "binb\\fl" /FPi87 /Ot $str.FOR /link llibce.lib /NOE
rm -f $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
