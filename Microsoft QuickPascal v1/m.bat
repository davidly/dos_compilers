@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.EXE 2>nul

ntvdm -r:. qpl %1.PAS

ntvdm -r:. -c -p %1.EXE
