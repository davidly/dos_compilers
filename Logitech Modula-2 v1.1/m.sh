#!/bin/bash
# build and run a benchmark, e.g. ./m.sh sieve

if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.LOD
rm -f $str.LNK
rm -f $str.REF
rm -f $str.MAP

ntvdm -u -r:. m2 comp $str.MOD /S- /R- /T-
ntvdm -u -r:. m2 link $str

rm -f $str.LNK
rm -f $str.REF
rm -f $str.MAP

ntvdm -u -r:. -c -p m2 $str.LOD
