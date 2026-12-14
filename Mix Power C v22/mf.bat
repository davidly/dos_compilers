@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use /f7 for 8087 floating point.

del /q MM.EXE MM.MIX 2>nul

ntvdm -r:. pc -f /c /ms /dpowerc /dDOSTIME /j /f7 /q MM.C || exit /b 1
ntvdm -r:. pcl MM || exit /b 1
del /q MM.MIX 2>nul

ntvdm -87 -r:. -c -p MM.EXE
