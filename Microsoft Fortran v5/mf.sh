#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use /FPi with the supplied runtime and enable the 8087 at run time.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:. -e:include=include,init=bin,path=bin,lib=lib,tmp=tmp "bin\\fl" /FPi /Ot MM.FOR
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
