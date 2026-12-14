#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Turbo BASIC detects the coprocessor when MM runs.

rm -f MM.EXE

ntvdm -u -r:. -c TBCL.EXE MM

ntvdm -u -87 -r:. -c -m -p MM.EXE
