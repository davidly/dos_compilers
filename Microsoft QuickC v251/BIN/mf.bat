@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Select inline 8087 arithmetic with /FPi87.

del /q MM.EXE MM.OBJ 2>nul

ntvdm -r:. -f "-e:include=..\include,lib=..\lib" qcl /FPi87 /Gs /Ox /DDOSTIME MM.C || exit /b 1
del /q MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
