@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use /f7 for 8087 floating point.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.MIX 2>nul

ntvdm -r:. pc -f /c /ms /dpowerc /dDOSTIME /j /f7 /q %1.C || exit /b 1
ntvdm -r:. pcl %1 || exit /b 1
del /q %1.MIX 2>nul

ntvdm -87 -r:. -c -p %1.EXE
