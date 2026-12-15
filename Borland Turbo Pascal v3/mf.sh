#!/bin/bash
set -e
# Build and run a benchmark with an 8087, e.g. ./mf.sh mm. mm's expected sum is 465880.
# T87CL is the command-line version of TURBO-87.COM. Rebuild with python3 build_turbocl.py --87.

if [ $# -eq 0 ]; then echo "usage: ./mf.sh benchmark, e.g. ./mf.sh mm" >&2; exit 1; fi
str=$(tr '[a-z]' '[A-Z]' <<< "$1")

rm -f $str.COM

ntvdm -u -87 -r:. -c T87CL.COM $str
python3 patchtp3.py $str.COM

ntvdm -u -87 -r:. -c -p $str.COM
