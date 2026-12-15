#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# The linker looks for the coprocessor version of C87REALS under the name REALS.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e REALS.LNK ]; then echo "Move REALS.LNK aside first." >&2; exit 1; fi
cp "C87REALS.LNK" REALS.LNK
trap 'rm -f REALS.LNK' EXIT
rm -f $str.LOD $str.LNK $str.REF $str.MAP

ntvdm -u -r:. m2 comp $str.MOD /S- /R- /T-
ntvdm -u -r:. m2 link $str
rm -f $str.LNK $str.REF $str.MAP

ntvdm -u -87 -r:. -c -p m2 $str.LOD
