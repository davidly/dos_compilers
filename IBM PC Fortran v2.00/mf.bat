@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Put 8087ONLY before the partial Fortran runtime.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.COD %1.LST %1.MAP 2>nul

ntvdm -r:. FOR1 "%1.FOR,,,;" || exit /b 1
ntvdm -r:. FOR2 || exit /b 1
ntvdm -r:. FOR3 || exit /b 1
ntvdm -r:. LINK %1,,,8087only.lib+partial.lib+dos20.lib || exit /b 1
del /q %1.OBJ %1.COD %1.LST %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
