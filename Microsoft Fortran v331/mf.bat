@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem Search 8087.LIB before the standard Fortran runtime.

del /q MM.EXE MM.LST MM.MAP MM.OBJ MM.COD 2>nul

ntvdm -r:. for1 MM,MM,MM,MM || exit /b 1
ntvdm -r:. pas2 || exit /b 1
ntvdm -r:. pas3 || exit /b 1
ntvdm -r:. -e:LIB=libs -f link MM,MM,MM,8087.lib+fortran.lib+cexec.lib || exit /b 1
del /q MM.LST MM.MAP MM.OBJ MM.COD 2>nul

ntvdm -87 -r:. -c -p MM.EXE
