@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use the small-model M87 math library.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.O 2>nul

ntvdm -r:.. "-e:include=c:\include,path=c:\bin" "..\bin\cc" -DAZTEC86 +F +A %1.C || exit /b 1
ntvdm -r:.. "-e:lib=c:\lib" "..\bin\ln" %1 "c:\lib\m87.lib" "c:\lib\c.lib" || exit /b 1
del /q %1.O 2>nul

ntvdm -87 -r:. -c -p %1.EXE
