#!/bin/bash
# build and run a benchmark, e.g. ./m.sh sieve

if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE
rm -f $str.OBJ

ntvdm -u -r:. -e:include=include,init=bin,path=bin,lib=lib,tmp=tmp "bin\\fl" /FPc /Ot $str.FOR

rm -f $str.OBJ

ntvdm -u -r:. -c -p $str.EXE
