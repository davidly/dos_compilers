@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The runtime detects the coprocessor when the program runs.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q EXE\%1.EXE OBJ\%1.OBJ 2>nul

ntvdm -r:. m2 /c %1 || exit /b 1
ntvdm -r:. m2 /l %1 || exit /b 1
del /q OBJ\%1.OBJ 2>nul

ntvdm -87 -r:. -c -p "EXE\%1.EXE"
