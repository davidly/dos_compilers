@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use /FPi with the supplied runtime and enable the 8087 at run time.

del /q MM.EXE MM.OBJ MM.MAP 2>nul

ntvdm -r:. -c qcl /FPi /DDOSTIME "/I..\include" /AS /Ox /Gs /c MM.C || exit /b 1
ntvdm -r:. -c link "MM,,MM,..\lib\slibce+..\lib\87" || exit /b 1
del /q MM.OBJ MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
