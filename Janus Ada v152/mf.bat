@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Generate hardware floating point with /F and select FLOAT87 with /F3.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.JRL %1.PRN %1.SYM 2>nul

ntvdm -r:. janus %1 /F /L /O1 || exit /b 1
ntvdm -r:. optimize %1 || exit /b 1
ntvdm -r:. jlink %1 /F3 /O1 || exit /b 1
del /q %1.JRL %1.PRN %1.SYM 2>nul

ntvdm -87 -r:. -c -p %1.EXE
