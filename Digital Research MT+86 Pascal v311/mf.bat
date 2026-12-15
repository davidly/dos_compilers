@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Link 87REALS in place of FPREALS.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.ERR %1.R86 2>nul

ntvdm -r:. mt86 %1 || exit /b 1
ntvdm -r:. linkmt %1 paslib.r86 87reals.r86 || exit /b 1
del /q %1.ERR %1.R86 2>nul

ntvdm -87 -r:. -c -p %1.EXE
