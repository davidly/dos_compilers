#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Compile the floating-point version with -f.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.MAP $str.OBJ

ntvdm -u -r:.. "-e:path=c:\\bin,lib=c:\\lib" "..\\bin\\ztc" $str.C "-Ic:\\include" -ms -f -c -DDOSTIME
ntvdm -u -r:.. "-e:path=c:\\bin,lib=c:\\lib" "..\\bin\\blink" ct+$str, $str, $str, ZLs.LIB /noi "/m;"
rm -f $str.MAP $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
