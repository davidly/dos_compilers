@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Link 87REALS in place of FPREALS.

del /q MM.EXE MM.ERR MM.R86 2>nul

ntvdm -r:. mt86 MM || exit /b 1
ntvdm -r:. linkmt MM paslib.r86 87reals.r86 || exit /b 1
del /q MM.ERR MM.R86 2>nul

ntvdm -87 -r:. -c -p MM.EXE
