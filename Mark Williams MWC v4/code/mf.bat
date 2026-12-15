@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The runtime detects the coprocessor when the program runs.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ 2>nul

ntvdm -r:.. "-e:CCHEAD=@C:\lib\cc -f -DMWC -VOPT" "..\bin\cc" %1.C -lm || exit /b 1
del /q %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
