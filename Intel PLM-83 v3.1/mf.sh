#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Link the Intel 8087 runtime supplied with iC-86.

if [ -e 8087.LIB ]; then echo "Move 8087.LIB aside first." >&2; exit 1; fi
cp "../Intel iC-86 Compiler v4.5/U/8087.LIB" 8087.LIB
trap 'rm -f 8087.LIB' EXIT
rm -f MM.EXE MM.LST MM.MP1 MM.OBJ DOSLIBS.LST DOSLIBS.OBJ

ntvdm -u -r:. PLM86 MM.PLM "OPTIMIZE(3)"
ntvdm -u -r:. ASM86 DOSLIBS.ASM
ntvdm -u -r:. LINK86 MM.OBJ,DOSLIBS.OBJ,PLM86.LIB,8087.LIB TO MM.EXE EXE
rm -f MM.LST MM.MP1 MM.OBJ DOSLIBS.LST DOSLIBS.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
