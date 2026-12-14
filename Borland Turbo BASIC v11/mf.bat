@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Turbo BASIC detects the coprocessor when MM runs.

del /q MM.EXE 2>nul

ntvdm -r:. -c TBCL.EXE MM || exit /b 1

ntvdm -87 -r:. -c -m -p MM.EXE
