@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem COMP-2 uses the floating-point runtime. The loader needs COBFP87.DLE in the working directory.

if exist COBFP87.DLE (echo Move COBFP87.DLE aside first. & exit /b 1)
copy /y "..\BINR\COBFP87.DLE" COBFP87.DLE >nul || exit /b 1
del /q MM.EXE MM.LST MM.GRP MM.MAP MM.OBJ 2>nul

ntvdm -r:.. -c "-e:path=c:\binb;c:\binr" COBOL MM,MM,MM,MM || goto failed
ntvdm -r:.. -h -c "-e:lib=c:\lib" LINK MM,,MM,,nul.def || goto failed
del /q MM.LST MM.GRP MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:.. -c -m -p "-e:path=c:\binb;c:\binr" MM.EXE
set "rc=%errorlevel%"
del /q COBFP87.DLE
exit /b %rc%

:failed
del /q COBFP87.DLE
exit /b 1
