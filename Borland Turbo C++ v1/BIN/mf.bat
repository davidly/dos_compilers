@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use -f87 to generate 8087 instructions.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ 2>nul

ntvdm -r:.. tcc -f87 -DDOSTIME -ms -Z -O -G "-I..\include" "-L..\lib" -e%1.EXE %1.C || exit /b 1
del /q %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
