@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Put the NDP library before the standard math library.

del /q MM.EXE MM.OBJ MM.MAP 2>nul

ntvdm -r:. -e:INCLUDE=. LC -ms -v -g MM.C || exit /b 1
ntvdm -r:. LINK "S\C.OBJ" "MM.OBJ,MM,,S\NDP.LIB+S\LCM.LIB+S\LC.LIB+LAPI.LIB" || exit /b 1
del /q MM.OBJ MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
