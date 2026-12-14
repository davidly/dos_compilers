@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem The linker looks for the coprocessor version of C87REALS under the name REALS.

if exist REALS.LNK (echo Move REALS.LNK aside first. & exit /b 1)
copy /y "C87REALS.LNK" REALS.LNK >nul || exit /b 1
del /q MM.LOD MM.LNK MM.REF MM.MAP 2>nul

ntvdm -r:. m2 comp MM.MOD /S- /R- /T- || goto failed
ntvdm -r:. m2 link MM || goto failed
del /q MM.LNK MM.REF MM.MAP 2>nul

ntvdm -87 -r:. -c -p m2 MM.LOD
set "rc=%errorlevel%"
del /q REALS.LNK
exit /b %rc%

:failed
del /q REALS.LNK
exit /b 1
