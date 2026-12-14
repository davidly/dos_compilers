@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The runtime detects the coprocessor when MM runs.

del /q EXE\MM.EXE OBJ\MM.OBJ 2>nul

ntvdm -r:. m2 /c MM || exit /b 1
ntvdm -r:. m2 /l MM || exit /b 1
del /q OBJ\MM.OBJ 2>nul

ntvdm -87 -r:. -c -p "EXE\MM.EXE"
