@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The REAL operations in this compiler require an 8087.

del /q MM.LOD MM.LNK MM.REF MM.MAP 2>nul

ntvdm -r:. m2 comp MM.MOD /S- /R- /T- || exit /b 1
ntvdm -r:. m2 link MM || exit /b 1
del /q MM.LNK MM.REF MM.MAP 2>nul

ntvdm -87 -r:. -c -p m2 MM.LOD
