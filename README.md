# pasc370

An ISO 7185 Pascal compiler for MVS 3.8j, intended to run on MVS 3.8j
itself and emit S/370 assembler for the system's own IFOX00 and IEWL,
as [cobc370](https://github.com/brazilofmux/cobc370) and
[fort370](https://github.com/brazilofmux/fort370) do for COBOL and
FORTRAN.

The front end is p7, the self-hosting ISO 7185 level 1 compiler from
the SLOW-32 tree ([slow32-public](https://github.com/brazilofmux/slow32-public),
`pascal/`; `PROVENANCE.md`). The S/370 code generator and the
run-time are new here.

## Where it stands

2026-11-29.

- **It compiles itself on MVS.** `PASC370`, the compiler built by its
  host build, compiles its own 6,300 lines on MVS 3.8j (TK5), read from
  cards, and writes the host's 62,976 lines of assembler byte for byte
  (`bench/selfhost.sh`), in 4.7 CPU seconds.
- **Against Stanford Pascal** on the same system it is about even:
  faster on a sieve and a record sort, level on recursion, a little
  behind on a real loop (`bench/results-2026-11-30.txt`).
- **The PAT** (Pascal-P5's acceptance test) prints P5's own output line
  for line, but for 45 lines that EBCDIC order or hexadecimal floating
  point legitimately change (`tests/run-pat.sh`, `tests/pat370.txt`).
- **p7's 76 tests** pass on MVS (`tests/run-tests.sh`), and pass again
  when every one is compiled, assembled and linked on the guest
  through PASCLG (`CLG=1 tests/run-tests.sh`).
- **It installs on MVS** with no host left in the loop: `make mvs` builds
  `PASC370.xmit` (the compiler) and `PASCRT.xmit` (the run-time as an
  autocall library), and `jcl/PASCLG.jcl` compiles, assembles (IFOX00),
  links (IEWL) and runs a program on the guest (`docs/INSTALL-MVS.txt`).
  The compiler IFOX00 and IEWL build there compiles itself to the host's
  assembler byte for byte (`bench/selfhost-mvs.sh`).

Characters are EBCDIC, as Hercules' default code page has them; `real`
is hexadecimal floating point, long, with exact decimal conversion both
ways.  Files are bound to DD names (`input` is SYSIN, `output` SYSPRINT,
any other program parameter its own name); files no parameter names are
temporary and kept in storage.  Routines of any size compile: past what
two code bases reach, the generator cuts them into segments.

## Using it

    make                       # out/pasc370, the cross compiler (needs fpc)
    make runtime               # out/rt, the run-time (needs cc370, as370)
    out/pasc370 prog.pas prog.asm
    bench/run370.py prog.pas[:input]   # compile, link, run on TK5
    make mvs                   # out/mvs: PASC370.xmit, PASCRT.xmit, PASCRT.upd

Built and tested with Free Pascal 3.2.2 (`-Miso`) as the seed, and
mvslovers' cc370 1.6.3 with libc370 2.29.2 for the run-time.

`bench/run370.py` needs `tk5-run` (or `RUNNER=`) to submit a deck and
collect its output, and fort370's HEXIN on the guest
(`HERC01.FORT370.UTIL`).

## License

MIT. See `LICENSE`.
