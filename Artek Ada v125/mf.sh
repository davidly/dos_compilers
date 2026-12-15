#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# Compile to an .AXE file and run the Ada interpreter with the coprocessor.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

if [ -e MF.ALB ]; then echo "Move MF.ALB aside first." >&2; exit 1; fi
cp -p ADA.ALB MF.ALB
trap 'mv -f MF.ALB ADA.ALB' EXIT
rm -f $str.AXE

ntvdm -u -r:. ADA $str.ADA /n
ntvdm -u -r:. LINKLIB $str

ntvdm -u -87 -r:. -c -p AI $str
