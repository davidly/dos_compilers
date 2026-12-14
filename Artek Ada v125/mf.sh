#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Compile to MM.AXE and run the Ada interpreter with the coprocessor.

if [ -e MF.ALB ]; then echo "Move MF.ALB aside first." >&2; exit 1; fi
cp -p ADA.ALB MF.ALB
trap 'mv -f MF.ALB ADA.ALB' EXIT
rm -f MM.AXE

ntvdm -u -r:. ADA MM.ADA /n
ntvdm -u -r:. LINKLIB MM

ntvdm -u -87 -r:. -c -p AI MM
