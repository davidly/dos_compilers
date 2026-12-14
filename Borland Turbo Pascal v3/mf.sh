#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# T87CL is the command-line version of TURBO-87.COM. Rebuild with python3 build_turbocl.py --87.

rm -f MM.COM

ntvdm -u -87 -r:. -c T87CL.COM MM
python3 patchtp3.py MM.COM

ntvdm -u -87 -r:. -c -p MM.COM
