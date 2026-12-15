@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Search 8087.LIB before the standard Fortran runtime.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.LST %1.MAP %1.OBJ %1.COD 2>nul

ntvdm -r:. for1 %1,%1,%1,%1 || exit /b 1
ntvdm -r:. pas2 || exit /b 1
ntvdm -r:. pas3 || exit /b 1
ntvdm -r:. -e:LIB=libs -f link %1,%1,%1,8087.lib+fortran.lib+cexec.lib || exit /b 1
del /q %1.LST %1.MAP %1.OBJ %1.COD 2>nul

ntvdm -87 -r:. -c -p %1.EXE
