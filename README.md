# pasc370

An ISO 7185 Pascal compiler for MVS 3.8j, intended to run on MVS 3.8j
itself and emit S/370 assembler for the system's own IFOX00 and IEWL,
as [cobc370](https://github.com/brazilofmux/cobc370) and
[fort370](https://github.com/brazilofmux/fort370) do for COBOL and
FORTRAN.

The front end is p7, the self-hosting ISO 7185 level 1 compiler from
the SLOW-32 tree (`PROVENANCE.md`). The S/370 code generator and the
run-time are new here.

## Where it stands

2026-11-29. Started: the front end is copied, and the plan is in
`docs/PLAN.md`. Nothing compiles to S/370 yet.

## License

MIT. See `LICENSE`.
