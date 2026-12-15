@echo off
rem build and run a benchmark, e.g. m sieve
setlocal

if "%~1"=="" (echo usage: m benchmark, e.g. m sieve & exit /b 1)

del %1.COM 2>nul

ntvdm -r:. -c ZBASICCL.COM %1

ntvdm -r:. -c -p %1.COM
