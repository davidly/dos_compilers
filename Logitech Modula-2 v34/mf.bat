@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Search the C87 library first for REAL operations.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.MAP %1.OBJ 2>nul

ntvdm -f -r:. "-e:m2sym=m2lib\sym" "m2exe\M2C.EXE" %1 || exit /b 1
ntvdm -h -f -r:. "-e:lib=m2lib\lib" link %1,,,c87lib m2lib "m2rts.lib;" || exit /b 1
del /q %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
