@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The COMP-2 matrices use the floating-point runtime.

del /q MM.EXE MM.OBJ MM.GRP MM.LST MM.MAP 2>nul

ntvdm -r:.. -c -d cobol MM,MM,MM,MM || exit /b 1
ntvdm -r:.. -h -c "-e:lib=c:\lib" mcv5link MM,,MM,,nul.def || exit /b 1
del /q MM.OBJ MM.GRP MM.LST MM.MAP 2>nul

ntvdm -87 -r:. -c -m -p MM.EXE
