#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Link 87REALS in place of FPREALS.

rm -f MM.EXE MM.ERR MM.R86

ntvdm -u -r:. mt86 MM
ntvdm -u -r:. linkmt MM paslib.r86 87reals.r86
rm -f MM.ERR MM.R86

ntvdm -u -87 -r:. -c -p MM.EXE
