#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use /FPi with the supplied runtime and enable the 8087 at run time.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.MAP

ntvdm -u -r:. -c qcl /FPi /DDOSTIME "/I..\\include" /AS /Ox /Gs /c $str.C
ntvdm -u -r:. -c link "$str,,$str,..\\lib\\slibce+..\\lib\\87"
rm -f $str.OBJ $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
