@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The runtime detects the coprocessor when MM runs.

del /q MM.EXE MM.OBJ MM.MAP 2>nul

ntvdm -r:. "-e:PATH=c:\SYS" "SYS\TSC" /m MM.pr || exit /b 1
del /q MM.OBJ MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
