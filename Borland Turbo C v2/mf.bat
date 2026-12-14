@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use -f87 to generate 8087 instructions.

del /q MM.EXE MM.OBJ MM.MAP 2>nul

ntvdm -r:. -c tcc -f87 -ls -DDOSTIME -G -O -Z -ms -Iinclude -Llib -r -eMM.EXE MM.C || exit /b 1
del /q MM.OBJ MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
