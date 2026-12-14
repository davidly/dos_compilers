@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Select inline 8087 arithmetic with /FPi87.

del /q MM.EXE MM.OBJ MM.MAP 2>nul

ntvdm -c -r:.. "-e:path=c:\bin;c:\binb,include=c:\include,lib=c:\lib" "..\BIN\CL.EXE" /FPi87 /nologo /B1 C1L /B2 C2L /Owx /FeMM.EXE MM.C || exit /b 1
del /q MM.OBJ MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
