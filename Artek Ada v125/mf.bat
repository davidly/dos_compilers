@echo off
setlocal
rem Build and run a benchmark with an 8087, e.g. mf mm. mm's expected sum is 465880.
rem Compile to an .AXE file and run the Ada interpreter with the coprocessor.

if "%~1"=="" (echo usage: mf benchmark, e.g. mf mm & exit /b 1)

if exist MF.ALB (echo Move MF.ALB aside first. & exit /b 1)
copy /y ADA.ALB MF.ALB >nul || exit /b 1
del /q %1.AXE 2>nul

ntvdm -r:. ADA %1.ADA /n || goto failed
ntvdm -r:. LINKLIB %1 || goto failed

ntvdm -87 -r:. -c -p AI %1
set "rc=%errorlevel%"
move /y MF.ALB ADA.ALB >nul || exit /b 1
exit /b %rc%

:failed
move /y MF.ALB ADA.ALB >nul
exit /b 1
