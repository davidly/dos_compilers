@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The runtime detects the coprocessor when the program runs.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.COD %1.LST %1.MAP 2>nul

ntvdm -r:. -c "binb\pas1" %1,%1,%1,%1 || exit /b 1
ntvdm -r:. -c "binb\pas2" || exit /b 1
ntvdm -r:. -c "binb\pas3" || exit /b 1
ntvdm -r:. -e:lib=lib -c "binb\link" %1 djldos,%1,%1,,nul.def || exit /b 1
del /q %1.OBJ %1.COD %1.LST %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
