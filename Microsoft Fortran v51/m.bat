@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.EXE 2>nul
del %1.OBJ 2>nul

ntvdm -r:. -e:include=include,init=bin,path=bin;binb,lib=lib,tmp=tmp binb\fl /FPc /Ot %1.FOR /link llibce.lib /NOE

del %1.OBJ 2>nul

ntvdm -r:. -c -p %1.EXE
