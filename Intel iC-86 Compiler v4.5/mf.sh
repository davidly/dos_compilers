#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use 8087.LIB in place of the DE8087 software emulator.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.EXE $str.LST $str.MP1 $str.OBJ

ntvdm -u -r:. -e::include:=inc ic86 $str.C small "optimize(3)" mod86 "diagnostic(" 2 ")" define "(INTELC)"
ntvdm -u -r:. link86 "libs\\cstdoss.obj,$str.obj,c:\\libs\\cdoss.lib,u\\cel87.lib,u\\8087.lib,libs\\clib87.lib" TO $str.EXE exe
rm -f $str.LST $str.MP1 $str.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
