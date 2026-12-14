#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use Microsoft object format and the DeSmet C887 runtime.

if [ -e MMLINK.EXE ]; then echo "Move MMLINK.EXE aside first." >&2; exit 1; fi
cp "../Microsoft C v3/LINK.EXE" MMLINK.EXE
trap 'rm -f MMLINK.EXE' EXIT
rm -f MM.EXE MM87.OBJ

ntvdm -u -r:. c88 MM87 m
ntvdm -u -r:. MMLINK "C MM87,MM,NUL,C887;"
rm -f MM87.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
