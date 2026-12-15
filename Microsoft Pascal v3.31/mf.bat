@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Search 8087.LIB before the standard Pascal runtime.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.COD %1.LST %1.MAP %1.OBJ 2>nul

ntvdm -r:. -c pas1 %1,%1,%1,%1 || exit /b 1
ntvdm -r:. -c pas2 || exit /b 1
ntvdm -r:. -c pas3 || exit /b 1
ntvdm -r:. -c link %1 djldos,,,8087.lib+pascal.lib+cexec.lib || exit /b 1
del /q %1.COD %1.LST %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
