@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use 8087.LIB in place of the DE8087 software emulator.

del /q MM.EXE MM.LST MM.MP1 MM.OBJ 2>nul

ntvdm -r:. -e::include:=inc ic86 MM.C small "optimize(3)" mod86 "diagnostic(" 2 ")" define "(INTELC)" || exit /b 1
ntvdm -r:. link86 "libs\cstdoss.obj,MM.obj,c:\libs\cdoss.lib,u\cel87.lib,u\8087.lib,libs\clib87.lib" TO MM.EXE exe || exit /b 1
del /q MM.LST MM.MP1 MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
