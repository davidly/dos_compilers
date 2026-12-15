@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use 8087.LIB in place of the DE8087 software emulator.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

del /q %1.EXE %1.LST %1.MP1 %1.OBJ 2>nul

ntvdm -r:. -e::include:=inc ic86 %1.C small "optimize(3)" mod86 "diagnostic(" 2 ")" define "(INTELC)" || exit /b 1
ntvdm -r:. link86 "libs\cstdoss.obj,%1.obj,c:\libs\cdoss.lib,u\cel87.lib,u\8087.lib,libs\clib87.lib" TO %1.EXE exe || exit /b 1
del /q %1.LST %1.MP1 %1.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
