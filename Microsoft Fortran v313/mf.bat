@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Link FORTRAN.L87 instead of the emulator library.

del /q MM.EXE MM.LST MM.MAP MM.OBJ MM.COD 2>nul

ntvdm -r:. FOR1 MM,MM,MM,MM || exit /b 1
ntvdm -r:. PAS2 || exit /b 1
ntvdm -r:. PAS3 || exit /b 1
ntvdm -r:. -f LINK MM,MM,MM,FORTRAN.L87 || exit /b 1
del /q MM.LST MM.MAP MM.OBJ MM.COD 2>nul

ntvdm -87 -r:. -c -p MM.EXE
