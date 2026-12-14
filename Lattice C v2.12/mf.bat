@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem LCS detects the coprocessor at runtime. Run the compiler passes separately.

del /q MM.EXE MM.OBJ MM.MAP MM.Q 2>nul

ntvdm -r:. LC1 MM -ms || exit /b 1
ntvdm -r:. LC2 MM || exit /b 1
ntvdm -r:. LINK CS.OBJ MM.OBJ,MM,,LCS.LIB || exit /b 1
del /q MM.OBJ MM.MAP MM.Q 2>nul

ntvdm -87 -r:. -c -p MM.EXE
