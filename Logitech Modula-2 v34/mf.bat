@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Search the C87 library first for REAL operations.

del /q MM.EXE MM.MAP MM.OBJ 2>nul

ntvdm -f -r:. "-e:m2sym=m2lib\sym" "m2exe\M2C.EXE" MM || exit /b 1
ntvdm -h -f -r:. "-e:lib=m2lib\lib" link MM,,,c87lib m2lib "m2rts.lib;" || exit /b 1
del /q MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
