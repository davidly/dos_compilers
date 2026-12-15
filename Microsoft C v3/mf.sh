#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.COD $str.MAP $str.OBJ

ntvdm -u -r:. cl /FPi87 /Ox /DDOSTIME /AS /Gs /Ze /Zp -I inc -I "inc\\sys" -L lib $str.C
ntvdm -u -r:. link "$str,,$str,lib\\slibfp+lib\\slibc+lib\\87"
rm -f $str.COD $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
