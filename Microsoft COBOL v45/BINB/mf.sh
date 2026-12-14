#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# COMP-2 uses the floating-point runtime. The loader needs COBFP87.DLE in the working directory.

if [ -e COBFP87.DLE ]; then echo "Move COBFP87.DLE aside first." >&2; exit 1; fi
cp "../BINR/COBFP87.DLE" COBFP87.DLE
trap 'rm -f COBFP87.DLE' EXIT
rm -f MM.EXE MM.LST MM.GRP MM.MAP MM.OBJ

ntvdm -u -r:.. -c "-e:path=c:\\binb;c:\\binr" COBOL MM,MM,MM,MM
ntvdm -u -r:.. -h -c "-e:lib=c:\\lib" LINK MM,,MM,,nul.def
rm -f MM.LST MM.GRP MM.MAP MM.OBJ

ntvdm -u -87 -r:.. -c -m -p "-e:path=c:\\binb;c:\\binr" MM.EXE
