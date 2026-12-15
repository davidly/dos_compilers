#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Use Microsoft object format and the DeSmet C887 runtime.
# c88 can't define macros on the command line, so MF87.C defines USE87 and includes the source.
# The C887 runtime lacks much of stdio, so only programs written for it (like mm with USE87) link.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e MMLINK.EXE ]; then echo "Move MMLINK.EXE aside first." >&2; exit 1; fi
if [ -e MF87.C ]; then echo "Move MF87.C aside first." >&2; exit 1; fi
cp "../Microsoft C v3/LINK.EXE" MMLINK.EXE
trap 'rm -f MMLINK.EXE MF87.C MF87.OBJ' EXIT
printf '#define USE87 1\r\n#include "%s.C"\r\n' "$str" > MF87.C
rm -f $str.EXE

ntvdm -u -r:. c88 MF87 m
ntvdm -u -r:. MMLINK "C MF87,$str,NUL,C887;"
rm -f MF87.OBJ

ntvdm -u -87 -r:. -c -p $str.EXE
