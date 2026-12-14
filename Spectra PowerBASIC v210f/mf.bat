@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem PowerBASIC detects the coprocessor when MM runs.

del /q MM.EXE 2>nul

ntvdm -r:. -c PBCL.EXE MM || exit /b 1

ntvdm -87 -x -r:. -c -m -p MM.EXE
