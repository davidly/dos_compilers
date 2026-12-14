#!/bin/bash
set -e
# Build and run MM with an 8087. Expected sum is 465880.
# Use the small-model M87 math library.

rm -f MM.EXE MM.O

ntvdm -u -r:.. "-e:include=c:\\include,path=c:\\bin" "..\\bin\\cc" -DAZTEC86 +F +A MM.C
ntvdm -u -r:.. "-e:lib=c:\\lib" "..\\bin\\ln" MM "c:\\lib\\m87.lib" "c:\\lib\\c.lib"
rm -f MM.O

ntvdm -u -87 -r:. -c -p MM.EXE
