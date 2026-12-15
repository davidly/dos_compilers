@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem PowerBASIC detects the coprocessor when the program runs.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE 2>nul

ntvdm -r:. -c PBCL.EXE %1 || exit /b 1

ntvdm -87 -x -r:. -c -m -p %1.EXE
