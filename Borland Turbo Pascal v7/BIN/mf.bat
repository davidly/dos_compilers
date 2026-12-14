@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Enable numeric coprocessor mode. MM.PAS selects Double in this mode.

del /q MM.EXE MM.MAP 2>nul

ntvdm -r:.. TPC.EXE MM.PAS "-$S-" -GD "/$N+" "/$E-" || exit /b 1
del /q MM.MAP 2>nul

ntvdm -87 -r:. -c -p MM.EXE
