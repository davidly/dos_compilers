@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Generate hardware floating point with /F and select FLOAT87 with /F3.

del /q MM.EXE MM.JRL MM.PRN MM.SYM 2>nul

ntvdm -r:. janus MM /F /L /O1 || exit /b 1
ntvdm -r:. optimize MM || exit /b 1
ntvdm -r:. jlink MM /F3 /O1 || exit /b 1
del /q MM.JRL MM.PRN MM.SYM 2>nul

ntvdm -87 -r:. -c -p MM.EXE
