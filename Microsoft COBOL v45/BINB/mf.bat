@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem COMP-2 uses the floating-point runtime. The loader needs COBFP87.DLE in the working directory.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist COBFP87.DLE (echo Move COBFP87.DLE aside first. & exit /b 1)
copy /y "..\BINR\COBFP87.DLE" COBFP87.DLE >nul || exit /b 1
del /q %1.EXE %1.LST %1.GRP %1.MAP %1.OBJ 2>nul

ntvdm -r:.. -c "-e:path=c:\binb;c:\binr" COBOL %1,%1,%1,%1 || goto failed
ntvdm -r:.. -h -c "-e:lib=c:\lib" LINK %1,,%1,,nul.def || goto failed
del /q %1.LST %1.GRP %1.MAP %1.OBJ 2>nul

ntvdm -87 -r:.. -c -m -p "-e:path=c:\binb;c:\binr" %1.EXE
set "rc=%errorlevel%"
del /q COBFP87.DLE
exit /b %rc%

:failed
del /q COBFP87.DLE
exit /b 1
