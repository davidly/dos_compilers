#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# This release lacks a built M87.LIB. Use the small-model library from v42b.

if [ -e M87.LIB ]; then echo "Move M87.LIB aside first." >&2; exit 1; fi
cp "../../Manx Aztec C86 v42b/LIB/M87.LIB" M87.LIB
trap 'rm -f M87.LIB' EXIT
rm -f MM.EXE MM.O

ntvdm -u -r:.. "-e:include=c:\\include,path=c:\\bin" "..\\bin\\cc" -DAZTEC86 +F +A MM.C
ntvdm -u -r:.. "-e:lib=c:\\lib" "..\\bin\\ln" MM "M87.LIB" "c:\\lib\\libs\\c.lib"
rm -f MM.O

ntvdm -u -87 -r:. -c -p MM.EXE
