@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The REAL operations in this compiler require an 8087.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.LOD %1.LNK %1.REF %1.MAP 2>nul

ntvdm -r:. m2 comp %1.MOD /S- /R- /T- || exit /b 1
ntvdm -r:. m2 link %1 || exit /b 1
del /q %1.LNK %1.REF %1.MAP 2>nul

ntvdm -87 -r:. -c -p m2 %1.LOD
