#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# PowerBASIC detects the coprocessor when MM runs.

rm -f MM.EXE

ntvdm -u -r:. -c PBCL.EXE MM

ntvdm -u -87 -x -r:. -c -m -p MM.EXE
