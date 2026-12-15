@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE 2>nul

ntvdm -r:. qpl %1.PAS "/$N+" "/$E-" || exit /b 1

ntvdm -87 -r:. -c -p %1.EXE
