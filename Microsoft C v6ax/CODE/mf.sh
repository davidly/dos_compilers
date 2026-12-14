#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Select inline 8087 arithmetic with /FPi87.

rm -f MM.EXE MM.OBJ MM.MAP

ntvdm -u -c -r:.. "-e:path=c:\\bin;c:\\binb,include=c:\\include,lib=c:\\lib" "..\\BIN\\CL.EXE" /FPi87 /nologo /B1 C1L /B2 C2L /Owx /FeMM.EXE MM.C
rm -f MM.OBJ MM.MAP

ntvdm -u -87 -r:. -c -p MM.EXE
