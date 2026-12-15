@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.EXE 2>nul
del %1.OBJ 2>nul

ntvdm -r:.. "-e:CCHEAD=@C:\lib\cc -f -DMWC -VOPT" ..\bin\cc %1.C -lm

del %1.OBJ 2>nul

ntvdm -r:. -c -p %1.EXE
