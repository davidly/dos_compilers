@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Put 8087ONLY before the partial Fortran runtime.

del /q MM.EXE MM.OBJ MM.COD MM.LST MM.MAP 2>nul

ntvdm -r:. FOR1 "MM.FOR,,,;" || exit /b 1
ntvdm -r:. FOR2 || exit /b 1
ntvdm -r:. FOR3 || exit /b 1
ntvdm -r:. LINK MM,,,8087only.lib+partial.lib+dos20.lib || exit /b 1
del /q MM.OBJ MM.COD MM.LST MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
