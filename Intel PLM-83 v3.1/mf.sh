#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Link the Intel 8087 runtime supplied with iC-86.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e 8087.LIB ]; then echo "Move 8087.LIB aside first." >&2; exit 1; fi
cp "../Intel iC-86 Compiler v4.5/U/8087.LIB" 8087.LIB
trap 'rm -f 8087.LIB' EXIT
rm -f $str.EXE $str.LST $str.MP1 $str.OBJ DOSLIBS.LST DOSLIBS.OBJ

ntvdm -u -r:. PLM86 $str.PLM "OPTIMIZE(3)"
ntvdm -u -r:. ASM86 DOSLIBS.ASM
ntvdm -u -r:. LINK86 $str.OBJ,DOSLIBS.OBJ,PLM86.LIB,8087.LIB TO $str.EXE EXE
rm -f $str.LST $str.MP1 $str.OBJ DOSLIBS.LST DOSLIBS.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
