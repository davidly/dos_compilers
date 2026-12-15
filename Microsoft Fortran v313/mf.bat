@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Link FORTRAN.L87 instead of the emulator library.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.LST %1.MAP %1.OBJ %1.COD 2>nul

ntvdm -r:. FOR1 %1,%1,%1,%1 || exit /b 1
ntvdm -r:. PAS2 || exit /b 1
ntvdm -r:. PAS3 || exit /b 1
ntvdm -r:. -f LINK %1,%1,%1,FORTRAN.L87 || exit /b 1
del /q %1.LST %1.MAP %1.OBJ %1.COD 2>nul

ntvdm -87 -r:. -c -p %1.EXE
