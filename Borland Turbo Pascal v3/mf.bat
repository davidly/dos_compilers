@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem T87CL is the command-line version of TURBO-87.COM. Rebuild with py -3 build_turbocl.py --87.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.COM 2>nul

ntvdm -87 -r:. -c T87CL.COM %1 || exit /b 1
py -3 patchtp3.py %1.COM || exit /b 1

ntvdm -87 -r:. -c -p %1.COM
