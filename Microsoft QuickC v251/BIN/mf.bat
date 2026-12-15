@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Select inline 8087 arithmetic with /FPi87.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ 2>nul

ntvdm -r:. -f "-e:include=..\include,lib=..\lib" qcl /FPi87 /Gs /Ox /DDOSTIME %1.C || exit /b 1
del /q %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
