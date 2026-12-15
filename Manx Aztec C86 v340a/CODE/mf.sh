#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use the small-model M87 math library.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.O

ntvdm -u -r:.. "-e:include=c:\\include,path=c:\\bin" "..\\bin\\cc" -DAZTEC86 +F +A $str.C
ntvdm -u -r:.. "-e:lib=c:\\lib" "..\\bin\\ln" $str "c:\\lib\\m87.lib" "c:\\lib\\c.lib"
rm -f $str.O

ntvdm -u -87 -r:. -c -p $str.EXE
