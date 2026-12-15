#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# COMP-2 uses the floating-point runtime. The loader needs COBFP87.DLE in the working directory.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e COBFP87.DLE ]; then echo "Move COBFP87.DLE aside first." >&2; exit 1; fi
cp "../BINR/COBFP87.DLE" COBFP87.DLE
trap 'rm -f COBFP87.DLE' EXIT
rm -f $str.EXE $str.LST $str.GRP $str.MAP $str.OBJ

ntvdm -u -r:.. -c "-e:path=c:\\binb;c:\\binr" COBOL $str,$str,$str,$str
ntvdm -u -r:.. -h -c "-e:lib=c:\\lib" LINK $str,,$str,,nul.def
rm -f $str.LST $str.GRP $str.MAP $str.OBJ

ntvdm -u -87 -r:.. -c -m -p "-e:path=c:\\binb;c:\\binr" $str.EXE
