@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use QB87 for hardware floating point. The compiler itself needs the coprocessor.

del /q MM.EXE MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c QB87.EXE "MM.BAS/O;" || exit /b 1
ntvdm -r:. -c LINK.EXE "MM,,MM,,,;" || exit /b 1
del /q MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
