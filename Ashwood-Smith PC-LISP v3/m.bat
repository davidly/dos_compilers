@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

ntvdm -r:. -c -p PC-LISP.EXE %1.LSP
