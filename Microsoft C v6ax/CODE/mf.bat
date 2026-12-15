@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Select inline 8087 arithmetic with /FPi87.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.MAP 2>nul

ntvdm -c -r:.. "-e:path=c:\bin;c:\binb,include=c:\include,lib=c:\lib" "..\BIN\CL.EXE" /FPi87 /nologo /B1 C1L /B2 C2L /Owx /Fe%1.EXE %1.C || exit /b 1
del /q %1.OBJ %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
