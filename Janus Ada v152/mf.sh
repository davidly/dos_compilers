#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Generate hardware floating point with /F and select FLOAT87 with /F3.

rm -f MM.EXE MM.JRL MM.PRN MM.SYM

ntvdm -u -r:. janus MM /F /L /O1
ntvdm -u -r:. optimize MM
ntvdm -u -r:. jlink MM /F3 /O1
rm -f MM.JRL MM.PRN MM.SYM

ntvdm -u -87 -r:. -c -p MM.EXE
