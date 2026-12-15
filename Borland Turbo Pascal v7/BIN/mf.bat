@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.MAP 2>nul

ntvdm -r:.. TPC.EXE %1.PAS "-$S-" -GD "/$N+" "/$E-" || exit /b 1
del /q %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
