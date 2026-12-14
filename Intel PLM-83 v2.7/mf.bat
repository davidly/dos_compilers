@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Link the Intel 8087 runtime supplied with iC-86.

if exist 8087.LIB (echo Move 8087.LIB aside first. & exit /b 1)
copy /y "..\Intel iC-86 Compiler v4.5\U\8087.LIB" 8087.LIB >nul || exit /b 1
del /q MM.EXE MM.LST MM.MP1 MM.OBJ DOSLIBS.LST DOSLIBS.OBJ 2>nul

ntvdm -r:. PLM86 MM.PLM "OPTIMIZE(3)" || goto failed
ntvdm -r:. ASM86 DOSLIBS.ASM || goto failed
ntvdm -r:. LINK86 MM.OBJ,DOSLIBS.OBJ,PLM86.LIB,8087.LIB TO MM.EXE EXE || goto failed
del /q MM.LST MM.MP1 MM.OBJ DOSLIBS.LST DOSLIBS.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
set "rc=%errorlevel%"
del /q 8087.LIB
exit /b %rc%

:failed
del /q 8087.LIB
exit /b 1
