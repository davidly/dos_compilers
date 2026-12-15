@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use /FPi with the supplied runtime and enable the 8087 at run time.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.OBJ %1.MAP 2>nul

ntvdm -r:. -c qcl /FPi /DDOSTIME "/I..\include" /AS /Ox /Gs /c %1.C || exit /b 1
ntvdm -r:. -c link "%1,,%1,..\lib\slibce+..\lib\87" || exit /b 1
del /q %1.OBJ %1.MAP 2>nul

ntvdm -87 -r:. -c -p %1.EXE
