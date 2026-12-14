@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use Microsoft object format and the DeSmet C887 runtime.

if exist MMLINK.EXE (echo Move MMLINK.EXE aside first. & exit /b 1)
copy /y "..\Microsoft C v3\LINK.EXE" MMLINK.EXE >nul || exit /b 1
del /q MM.EXE MM87.OBJ 2>nul

ntvdm -r:. c88 MM87 m || goto failed
ntvdm -r:. MMLINK "C MM87,MM,NUL,C887;" || goto failed
del /q MM87.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
set "rc=%errorlevel%"
del /q MMLINK.EXE
exit /b %rc%

:failed
del /q MMLINK.EXE
exit /b 1
