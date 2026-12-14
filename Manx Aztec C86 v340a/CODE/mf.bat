@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Use the small-model M87 math library.

del /q MM.EXE MM.O 2>nul

ntvdm -r:.. "-e:include=c:\include,path=c:\bin" "..\bin\cc" -DAZTEC86 +F +A MM.C || exit /b 1
ntvdm -r:.. "-e:lib=c:\lib" "..\bin\ln" MM "c:\lib\m87.lib" "c:\lib\c.lib" || exit /b 1
del /q MM.O 2>nul

ntvdm -87 -r:. -c -p MM.EXE
