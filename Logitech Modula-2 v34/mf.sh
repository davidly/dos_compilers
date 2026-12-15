#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Search the C87 library first for REAL operations.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.MAP $str.OBJ

ntvdm -u -f -r:. "-e:m2sym=m2lib\\sym" "m2exe\\M2C.EXE" $str
ntvdm -u -h -f -r:. "-e:lib=m2lib\\lib" link $str,,,c87lib m2lib "m2rts.lib;"
rm -f $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
