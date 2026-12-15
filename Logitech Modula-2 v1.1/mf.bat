@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem The linker looks for the coprocessor version of C87REALS under the name REALS.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist REALS.LNK (echo Move REALS.LNK aside first. & exit /b 1)
copy /y "C87REALS.LNK" REALS.LNK >nul || exit /b 1
del /q %1.LOD %1.LNK %1.REF %1.MAP 2>nul

ntvdm -r:. m2 comp %1.MOD /S- /R- /T- || goto failed
ntvdm -r:. m2 link %1 || goto failed
del /q %1.LNK %1.REF %1.MAP 2>nul

ntvdm -87 -r:. -c -p m2 %1.LOD
set "rc=%errorlevel%"
del /q REALS.LNK
exit /b %rc%

:failed
del /q REALS.LNK
exit /b 1
