@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

del /q MM.EXE MM.OBJ 2>nul

ntvdm -r:.. "..\PPC" MM "/$N+" || exit /b 1
ntvdm -r:.. -e:lib=.. "..\SBLINK" MM || exit /b 1
del /q MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
