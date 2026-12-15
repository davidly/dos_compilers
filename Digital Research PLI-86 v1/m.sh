#!/bin/bash
# build and run a benchmark, e.g. ./m.sh sieve

if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE
rm -f $str.OBJ
rm -f $str.SYM

ntvdm -u -r:. pli.exe $str "\$L" "\$I"
ntvdm -u -r:. link86 $str,plilib.l86,pcdio.obj,div2.obj,fdiv2.obj

rm -f $str.OBJ
rm -f $str.SYM

ntvdm -u -r:. -c -p $str.EXE
