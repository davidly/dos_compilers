@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem LCS detects the coprocessor at runtime. Run the compiler passes separately.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.MAP %1.Q 2>nul

ntvdm -r:. LC1 %1 -ms || exit /b 1
ntvdm -r:. LC2 %1 || exit /b 1
ntvdm -r:. LINK CS.OBJ %1.OBJ,%1,,LCS.LIB || exit /b 1
del /q %1.OBJ %1.MAP %1.Q 2>nul

ntvdm -87 -r:. -c -p %1.EXE
