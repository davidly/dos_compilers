@echo off
setlocal
rem Build and run MM with an 8087. Expected sum is 465880.
rem T87CL is the command-line version of TURBO-87.COM. Rebuild with py -3 build_turbocl.py --87.

del /q MM.COM 2>nul

ntvdm -87 -r:. -c T87CL.COM MM || exit /b 1
py -3 patchtp3.py MM.COM || exit /b 1

ntvdm -87 -r:. -c -p MM.COM
