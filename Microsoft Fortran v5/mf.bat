@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use /FPi with the supplied runtime and enable the 8087 at run time.

del /q MM.EXE MM.OBJ 2>nul

ntvdm -r:. -e:include=include,init=bin,path=bin,lib=lib,tmp=tmp "bin\fl" /FPi /Ot MM.FOR || exit /b 1
del /q MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
