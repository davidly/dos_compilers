@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Compile the floating-point version with -f.

del /q MM.EXE MM.MAP MM.OBJ 2>nul

ntvdm -r:.. "-e:path=c:\bin,lib=c:\lib" "..\bin\ztc" MM.C "-Ic:\include" -ms -f -c -DDOSTIME || exit /b 1
ntvdm -r:.. "-e:path=c:\bin,lib=c:\lib" "..\bin\blink" ct+MM, MM, MM, ZLs.LIB /noi "/m;" || exit /b 1
del /q MM.MAP MM.OBJ 2>nul

ntvdm -87 -r:. -c -p MM.EXE
