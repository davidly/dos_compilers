@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The COMP-2 matrices use the floating-point runtime.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.GRP %1.LST %1.MAP 2>nul

ntvdm -r:.. -c -d cobol %1,%1,%1,%1 || exit /b 1
ntvdm -r:.. -h -c "-e:lib=c:\lib" mcv5link %1,,%1,,nul.def || exit /b 1
del /q %1.OBJ %1.GRP %1.LST %1.MAP 2>nul

ntvdm -87 -r:. -c -m -p %1.EXE
