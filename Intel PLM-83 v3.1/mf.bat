@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Link the Intel 8087 runtime supplied with iC-86.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist 8087.LIB (echo Move 8087.LIB aside first. & exit /b 1)
copy /y "..\Intel iC-86 Compiler v4.5\U\8087.LIB" 8087.LIB >nul || exit /b 1
del /q %1.EXE %1.LST %1.MP1 %1.OBJ DOSLIBS.LST DOSLIBS.OBJ 2>nul

ntvdm -r:. PLM86 %1.PLM "OPTIMIZE(3)" || goto failed
ntvdm -r:. ASM86 DOSLIBS.ASM || goto failed
ntvdm -r:. LINK86 %1.OBJ,DOSLIBS.OBJ,PLM86.LIB,8087.LIB TO %1.EXE EXE || goto failed
del /q %1.LST %1.MP1 %1.OBJ DOSLIBS.LST DOSLIBS.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
set "rc=%errorlevel%"
del /q 8087.LIB
exit /b %rc%

:failed
del /q 8087.LIB
exit /b 1
