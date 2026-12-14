@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Select inline 8087 arithmetic with /FPi87.

del /q MM.EXE MM.COD MM.MAP MM.OBJ 2>nul

ntvdm -r:. cl /FPi87 /Ox /DDOSTIME /AS /Gs /Ze /Zp -I inc -I "inc\sys" -L lib MM.C || exit /b 1
ntvdm -r:. link "MM,,MM,lib\slibfp+lib\slibc+lib\87" || exit /b 1
del /q MM.COD MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
