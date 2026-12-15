@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Use Microsoft object format and the DeSmet C887 runtime.
rem c88 can't define macros on the command line, so MF87.C defines USE87 and includes the source.
rem The C887 runtime lacks much of stdio, so only programs written for it (like mm with USE87) link.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist MMLINK.EXE (echo Move MMLINK.EXE aside first. & exit /b 1)
if exist MF87.C (echo Move MF87.C aside first. & exit /b 1)
copy /y "..\Microsoft C v3\LINK.EXE" MMLINK.EXE >nul || exit /b 1
> MF87.C echo #define USE87 1
>> MF87.C echo #include "%1.C"
del /q %1.EXE 2>nul

ntvdm -r:. c88 MF87 m || goto failed
ntvdm -r:. MMLINK "C MF87,%1,NUL,C887;" || goto failed
del /q MF87.OBJ 2>nul

ntvdm -87 -r:. -c -p %1.EXE
set "rc=%errorlevel%"
del /q MMLINK.EXE MF87.C
exit /b %rc%

:failed
del /q MMLINK.EXE MF87.C MF87.OBJ 2>nul
exit /b 1
