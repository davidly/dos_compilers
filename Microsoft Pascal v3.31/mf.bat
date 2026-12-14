@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Search 8087.LIB before the standard Pascal runtime.

del /q MM.EXE MM.COD MM.LST MM.MAP MM.OBJ 2>nul

ntvdm -r:. -c pas1 MM,MM,MM,MM || exit /b 1
ntvdm -r:. -c pas2 || exit /b 1
ntvdm -r:. -c pas3 || exit /b 1
ntvdm -r:. -c link MM djldos,,,8087.lib+pascal.lib+cexec.lib || exit /b 1
del /q MM.COD MM.LST MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
