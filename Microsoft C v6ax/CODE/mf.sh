#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.OBJ $str.MAP

ntvdm -u -c -r:.. "-e:path=c:\\bin;c:\\binb,include=c:\\include,lib=c:\\lib" "..\\BIN\\CL.EXE" /FPi87 /nologo /B1 C1L /B2 C2L /Owx /Fe$str.EXE $str.C
rm -f $str.OBJ $str.MAP

ntvdm -u -87 -r:. -c -p $str.EXE
