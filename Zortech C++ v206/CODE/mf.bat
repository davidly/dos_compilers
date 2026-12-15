@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Compile the floating-point version with -f.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.MAP %1.OBJ 2>nul

ntvdm -r:.. "-e:path=c:\bin,lib=c:\lib" "..\bin\ztc" %1.C "-Ic:\include" -ms -f -c -DDOSTIME || exit /b 1
ntvdm -r:.. "-e:path=c:\bin,lib=c:\lib" "..\bin\blink" ct+%1, %1, %1, ZLs.LIB /noi "/m;" || exit /b 1
del /q %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
