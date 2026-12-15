@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.EXE 2>nul
del %1.O 2>nul
del ctmp* 2>nul

ntvdm -r:.. -e:include=c:\include,path=c:\bin ..\bin\cc -DAZTEC86 +F +A %1.C
ntvdm -r:.. -e:lib=c:\lib ..\bin\ln %1 c:\lib\libs\m.lib c:\lib\libs\c.lib

del %1.O 2>nul
del ctmp* 2>nul

ntvdm -r:. -c -p %1.EXE
