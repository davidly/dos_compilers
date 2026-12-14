#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use /f7 for 8087 floating point.

rm -f MM.EXE MM.MIX

ntvdm -u -r:. pc -f /c /ms /dpowerc /dDOSTIME /j /f7 /q MM.C
ntvdm -u -r:. pcl MM
rm -f MM.MIX

ntvdm -u -87 -r:. -c -p MM.EXE
