@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The runtime detects the coprocessor when MM runs.

del /q MM.EXE MM.OBJ MM.COD MM.LST MM.MAP 2>nul

ntvdm -r:. -c "binb\pas1" MM,MM,MM,MM || exit /b 1
ntvdm -r:. -c "binb\pas2" || exit /b 1
ntvdm -r:. -c "binb\pas3" || exit /b 1
ntvdm -r:. -e:lib=lib -c "binb\link" MM djldos,MM,MM,,nul.def || exit /b 1
del /q MM.OBJ MM.COD MM.LST MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
