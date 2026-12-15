@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Put the NDP library before the standard math library.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.MAP 2>nul

ntvdm -r:. -e:INCLUDE=. LC -ms -v -g %1.C || exit /b 1
ntvdm -r:. LINK "S\C.OBJ" "%1.OBJ,%1,,S\NDP.LIB+S\LCM.LIB+S\LC.LIB+LAPI.LIB" || exit /b 1
del /q %1.OBJ %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
