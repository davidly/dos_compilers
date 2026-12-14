#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

rm -f MM.EXE MM.OBJ

ntvdm -u -r:. "-e:include=include,init=bin,path=bin;binb,lib=lib,tmp=tmp" "binb\\fl" /FPi87 /Ot MM.FOR /link llibce.lib /NOE
rm -f MM.OBJ

ntvdm -u -87 -r:. -c -p MM.EXE
