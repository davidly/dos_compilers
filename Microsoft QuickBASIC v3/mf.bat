@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use QB87 for hardware floating point. The compiler itself needs the coprocessor.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:. -c QB87.EXE "%1.BAS/O;" || exit /b 1
ntvdm -r:. -c LINK.EXE "%1,,%1,,,;" || exit /b 1
del /q %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
