@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The runtime detects the coprocessor when MM runs.

del /q MM.EXE MM.LST MM.MAP MM.OBJ 2>nul

ntvdm -r:. -c bc MM.BAS MM.OBJ MM.LST /O || exit /b 1
ntvdm -r:. -c link "MM,,MM,,,;" || exit /b 1
del /q MM.LST MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
