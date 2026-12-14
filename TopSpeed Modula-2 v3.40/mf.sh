#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# The runtime detects the coprocessor when MM runs.

rm -f MM.EXE MM.OBJ MM.MAP

ntvdm -u -r:. "-e:PATH=c:\\SYS" "SYS\\TSC" /m MM.pr
rm -f MM.OBJ MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
