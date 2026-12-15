@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ 2>nul

ntvdm -r:.. "..\PPC" %1 "/$N+" || exit /b 1
ntvdm -r:.. -e:lib=.. "..\SBLINK" %1 || exit /b 1
del /q %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
