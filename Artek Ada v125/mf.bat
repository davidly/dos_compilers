@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Compile to MM.AXE and run the Ada interpreter with the coprocessor.

if exist MF.ALB (echo Move MF.ALB aside first. & exit /b 1)
copy /y ADA.ALB MF.ALB >nul || exit /b 1
del /q MM.AXE 2>nul

ntvdm -r:. ADA MM.ADA /n || goto failed
ntvdm -r:. LINKLIB MM || goto failed

ntvdm -87 -r:. -c -p AI MM
set "rc=%errorlevel%"
move /y MF.ALB ADA.ALB >nul || exit /b 1
exit /b %rc%

:failed
move /y MF.ALB ADA.ALB >nul
exit /b 1
