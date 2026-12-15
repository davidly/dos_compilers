@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem This release lacks a built M87.LIB. Use the small-model library from v42b.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist M87.LIB (echo Move M87.LIB aside first. & exit /b 1)
copy /y "..\..\Manx Aztec C86 v42b\LIB\M87.LIB" M87.LIB >nul || exit /b 1
del /q %1.EXE %1.O 2>nul

ntvdm -r:.. "-e:include=c:\include,path=c:\bin" "..\bin\cc" -DAZTEC86 +F +A %1.C || goto failed
ntvdm -r:.. "-e:lib=c:\lib" "..\bin\ln" %1 "M87.LIB" "c:\lib\libs\c.lib" || goto failed
del /q %1.O 2>nul

ntvdm -87 -r:. -c -p %1.EXE
set "rc=%errorlevel%"
del /q M87.LIB
exit /b %rc%

:failed
del /q M87.LIB
exit /b 1
