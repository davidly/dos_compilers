#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Search 8087.LIB before the standard Fortran runtime.

rm -f MM.EXE MM.LST MM.MAP MM.OBJ MM.COD

ntvdm -u -r:. for1 MM,MM,MM,MM
ntvdm -u -r:. pas2
ntvdm -u -r:. pas3
ntvdm -u -r:. -e:LIB=libs -f link MM,MM,MM,8087.lib+fortran.lib+cexec.lib
rm -f MM.LST MM.MAP MM.OBJ MM.COD

ntvdm -u -87 -r:. -c -p MM.EXE
