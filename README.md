# dos_compilers
MS-DOS compilers, assemblers, and interpreters

The license for this repo applies to code I wrote for this repo including versions of the sieve, e, ttt, tm, and mm benchmarks and the build scripts to invoke the tools. The various DOS tools and documentation each have their own respective license terms. In a few cases I used the sieve benchmark that shipped with the tools, so obviously those copies fall under the license of the respective tool.

I do not own the copyright for any of these tools. This repo is simply an aggregation of the tools to ease testing of my NTVDM DOS 3.3 emulator.

In some cases where required I've copied an assembler or linker that did not ship with a given compiler into folders so binaries can be produced. These tools belong to their respective owners.

These tools are available for download from many sites on the internet. They are often in forms that make their extraction and/or use difficult. This repo simplifies the process.

**If you own the copyright to any of these tools and want me to take them down, please let me know and I'll do so ASAP. It's not my intention to pirate anyone's software.**

I can't vouch that any of these tools match their official distribution form. Many of these were apparently taken from snapshots on peoples' machines through the years and include changes, files, and/or configuration not found in a pristine distribution. 

In some cases I've included user manuals in PDF form that I've found online for the various compilers. They sometimes match the version and sometimes not, but they are always helpful.

I can vouch that the m.bat/m.sh script in each folder builds working benchmark binaries using NTVDM on Windows, Linux, and MacOS. In the cases of tools that can't be invoked via the command-line, those tools also produce working benchmark binaries in NTVDM.

It is my intention to show each tool in its best light with respect to the benchmarks. If you know of better optimization flags or ways to improve the benchmark source code for a given tool, please feel free to submit a pull request or open an issue. That said, I want to avoid cheap hacks like using peek/poke in BASIC instead of variables.

The benchmarks include:
  * sieve: The classic from BYTE Magazine that counts prime numbers. Measures array and loop performance.
  * e: Computes the irrational number e to 192 digits. Measures integer multiply/divide along with array and loop performance.
  * ttt: proves you can't win at tic-tac-toe if the opponent is competent. Measures function call and stack access along with array and loop performance.
  * tm: test malloc. This calls malloc/calloc/free in the C runtime to measure performance. It's C-only and many C compilers can't run it.
  * mm: matrix multiply. Jerry Pournelle's benchmark from the October 1982 BYTE Magazine multiplies two 20x20 matrices and sums the result. Measures math and two-dimensional array indexing. The table has two columns for it. mm fp (MM.* sources) uses floating point; A and B hold small whole numbers, so every floating point format computes the sum 465880 exactly (RHA ALGOL's 3-byte mantissa gets 465879.8). mm int (MMI.* sources) does the same arithmetic with 16-bit integers: each element of C fits in 16 bits, and the sum, which doesn't, is kept in base 10000 (the LISPs use their own integers, which are wider). A tool runs whichever versions its language supports, so a blank cell shows which kind of number it lacks, or that its floating point needs a coprocessor. Comparing a tool's two columns shows the cost of its floating point.

The original BYTE listings of mm in BASIC and Pascal both have bugs, and not the same ones, that go unnoticed only because the benchmark's matrices are square. Both declare A as m x n, B as n x m, and C as m x m. In both, the multiply loop runs j to n and k to m when it should run j to m and k to n. The BASIC listing also fills B with the row and column bounds swapped, and fills and sums C with columns running to n instead of m; the Pascal listing gets those right. The code only works when all the dimensions are the same, like 20x20. The mm sources in this repo have those bugs fixed.

## Running matrix multiplication with an 8087

The `mf.bat` and `mf.sh` scripts build a benchmark to use the 8087 and run it with `ntvdm -87`. Like `m.bat` and `m.sh`, they take the benchmark's name as an argument and run from their own directory. For the matrix benchmark, `mm`, the expected sum is **465880**. Some programs check it internally and print a message. The performance report from `-p` includes estimated coprocessor cycles.

Use an NTVDM build whose help lists `-87`. With freshly built `ntvdm` and `dos_compilers` checkouts next to each other, start in the root of `dos_compilers`. In Windows Command Prompt run

```bat
set "PATH=%CD%\..\ntvdm;%PATH%"
cd "Borland Turbo C v2"
mf.bat mm
```

In Bash run

```bash
export PATH="$PWD/../ntvdm:$PATH"
cd "Borland Turbo C v2"
./mf.sh mm
```

Each script shows the compiler and linker commands. For example, Turbo C uses `-f87`, Janus Ada uses `/F` and `/F3`, and Turbo Pascal 4 and later use `/$N+` with `Double`. Some runtimes automatically select the 8087 at startup. Others need a specific math library. Turbo Pascal 4 and QuickBASIC 3 also need `-87` while compiling.

The 56 examples cover these toolchains.

| Language | Distributions |
| --- | --- |
| Ada | Artek (interpreter), Janus |
| BASIC | Turbo BASIC, QuickBASIC 3, 4, 4.5 and 7.1, PowerBASIC |
| C and C++ | Turbo C 1 and 2, Turbo C++ 1, DeSmet C88 3.1b, Intel iC-86, Lattice 2.12 and 3.30, Manx Aztec 3.40a, 4.2b and 5.2a, Mark Williams 4, Microsoft C 3 through 6, QuickC 1, 2 and 2.51, Mix Power C 1 and 2.2, Zortech 2.06 and 3.01 |
| COBOL | Microsoft 4.5 and 5 using COMP-2 |
| Fortran | IBM 2, Microsoft 3.13, 3.31, 4.1, 5 and 5.1 |
| Modula-2 | Logitech 1, 1.1 and 3.4, TopSpeed 1.15 and 3.40 |
| Pascal | Turbo Pascal 3 through 7 including 5.5, Digital Research MT+86, Microsoft 3.31 and 4, QuickPascal, Stony Brook |
| PL/M | Intel PL/M-86 2.7 and 3.1 |

Keep the repository layout intact. DeSmet borrows Microsoft's C 3 linker, PL/M uses the iC-86 copy of `8087.LIB`, and Manx 5.2a uses the 4.2b copy of `M87.LIB`. The scripts remove temporary copies when finished. Turbo Pascal 3 uses Python 3 to skip the startup speed test, as in the regular build. Its bundled `T87CL.COM` can be regenerated with `python3 build_turbocl.py --87` using GNU binutils.

The ordinary `m` scripts still run without `-87`. The `mm fp` column in the performance table measures software floating point. It excludes programs that require a coprocessor, including Logitech Modula-2 1 and 1.1, Intel PL/M-86 and Free Pascal's i8086-msdos target. Bruce's bcc has no floating point support for DOS, and BA BASIC and OneImage have only integers. True BASIC has only floating point, so it has no mm int time. Artek Ada's native code (the comp row) has no mm times: its a86 translator produces wrong code for every variation of the program tried, though the interpreter runs it correctly.

## Running the complete performance report

`./perfrun.sh` (or `perfrun.bat` on Windows) builds and times all supported
benchmarks in private temporary copies. Its terminal listing includes `mm87`,
and `perfrun_results.csv` includes `mm 8087 ms` beside the existing `mm fp ms`
software floating-point column. Unsupported 8087 cases print `-` and leave the
CSV cell blank. Each measured run must print the expected matrix sum, 465880.

```bash
./perfrun.sh --ntvdm ../ntvdm/ntvdm
./perfrun.sh --ntvdm ../ntvdm/ntvdm -b mm87
```

The first command runs the complete report; the second runs only the 59 verified
8087 cases (56 `mf` scripts and three QuickBASIC interpreters). Name filters,
`-j` concurrency, `-t` timeouts, and `-k` logs work for both. As with other
filtered runs, `-b` writes a report containing only the selected benchmarks.
`-b mm` still selects software floating point. The 8087 times use NTVDM's total
reported cycles, including coprocessor overlap, divided by 4,770 and rounded
down to milliseconds. Artek's native-code row has no 8087 measurement.

The runner detects available `mf.sh`/`mf.bat` scripts and invokes them with
`mm`. It runs the three QuickBASIC interpreters directly with `-87`.
Borrowed linker/library files are copied into each row's private workspace;
the compiler distributions in the checkout are never modified.

Runner checks: `python3 -m unittest discover -s tests -p test_perfrun.py`.

## Running the standard benchmarks

To run the compilers on Windows, use the m.bat script in each folder. Sometimes m.bat is in a subfolder named "bin" or "code". On Linux or MacOS use m.sh. You may need to "chmod 777 m.sh" before you can invoke it. For example (on Windows):
  * m sieve
  * m e
  * m ttt
  * m mm
    
To run the resulting apps, use NTVDM's -c flag to force console mode and -p flag to show performance information. The interpreters have other modes for running; see their respective m.bat/m.sh files for details.

  * ntvdm -c -p sieve
  * ntvdm -c -p e
  * ntvdm -c -p ttt
  * ntvdm -c -p mm
    
The Borland Turbo Pascal v1 through v3 scripts use TURBOCL.COM for command-line builds. To regenerate it from the bundled TURBO.COM, run build_turbocl.py with Python 3 and GNU binutils with i386 support. The QuickBASIC 2.x and 3.00 scripts use the original QB.EXE separate-compilation mode and LINK.EXE. The QB.EXE in the v200 folder reports version 2.01. The ZBasic 4.02 scripts use ZBASICCL.COM, which can be regenerated from ZBASIC.COM with build_zbasiccl.py and the same tools. The Turbo BASIC 1.1 and PowerBASIC 2.10f scripts use TBCL.EXE and PBCL.EXE, respectively. Run build_basiccl.py in either folder to regenerate its executable with the same tools.

The Microsoft COBOL benchmarks use an explicit stack for ttt, including v1.12 and v2.1, which do not support recursive PERFORM. All sieve versions run ten passes over 8,190 flags; v1.12 and v2.1 use two 4,095-byte windows. The e benchmarks generate 192 digits in blocks, using packed decimal in the older versions and native binary arithmetic in v3.00A, v4.5, and v5.0. Native-code ttt versions retain ten iterations; the table reports the time for one iteration.

The Lisp benchmarks use storage suited to each interpreter: native arrays and hunks in PC-LISP, and list-tail traversal with native LOOP control in muLISP. Sieve runs ten passes over 8,190 odd candidates; e uses integer digit blocks while retaining the original 200-cell factorial spigot. The timings include interpreter startup and, for muLISP, loading COMMON.LSP and STRUCTUR.LSP. The muLISP ttt runs ten repetitions, with the table reporting the time for one.

The BA compiler is in the [tic-tac-toe and its applicability to nuclear war](https://github.com/davidly/ttt) repo. It generates code for 6502, 8080, 8086, 68000, x86, x64, arm32, arm64, and 64-bit RISC-V.

If you're running Linux or MacOS and see perplexing compilation errors, it could be your source files don't have cr/lf line separators. Use unix2dos to add them; some of these compilers require them. Some compilers require a ^Z / 0x1a at the end of files; CB86 is an example. Again, if you see build errors this may be the problem.

Here are runtimes for the benchmarks in milliseconds for a 4.77Mhz 8086 (not 8088) as emulated by [NTVDM](https://github.com/davidly/ntvdm)

The [spreadsheet](images/table.xlsx) shows software floating point in `mm fp` and estimated 8087 times in `mm 8087`. Rows that `perfrun.sh` builds use NTVDM 46fce5c, which counts 8086 cycles from Intel's instruction timings; the 8087 column runs it with `-87`. The cross-compiler, BA BASIC and OI rows predate that version. Each time is the reported cycle count divided by 4,770, rounded down to whole milliseconds. The 56 `mf` examples and three QuickBASIC interpreter runs all produced 465880 and identical cycle counts on Windows and Linux. Blank cells mean no verified timing is available.

For the QuickBASIC interpreter rows, run `ntvdm -87 -r:. -c -p QB /RUN MM.BAS` in the QuickBASIC 4 or 4.5 directory. Use `QBX` for 7.1 and add `-u` on Unix.

<img alt="table" src="images/table.jpg" />

