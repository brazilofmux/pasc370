# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`c92d5491` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `ext`, `exterr`, `list`, `prt-verdicts.txt` | `pascal/tests/`, as of `d0414321`; `NAME.exp370`, `NAME.err370`, `NAME.skip370` and `exterr/fortactual` are this repository's own |
| `units/` | `pascal/units/`: Turbo's Crt, Dos and Printer units, the same source (Crt's run-time is an ANSI terminal's, not MVS's) |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `c92d5491`.
Their SHA-256 at the copy:

```
d5210f6cb251d8ab5c0330bde5127768bcc00cdebecea37e0fb4ba3823bb9524  src/head.pas
858f10f78d16adef91fc03405f3b47998f3c24258754fc405432749dd505487a  src/parse.pas
c21e9041dbc8efb850c9e2aecdb44cd3be9e9adb6cd929f8eede48c599eead2a  src/scan.pas
a13f1b0a90b0a0030b6fa2d11c5cf7a5a331d804a26d039240a471dbb86036ee  src/types.pas
8a41774f1ed95cbfdf48b69a15f9be7ae0a605f259571a032746d8cf1b54a5dc  src/vars.pas
c54231fdb12de1bfc3addfb377e31f4f0222ac27404ff03ded384a89a4134c43  src/s32/const.pas
6f2b395978d4e285601550a59adc3d7cc8e5b8e43e5ecd4f19daa27eb711d55b  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
b59981976cccf88178b3b4f5b09a3d73ab77c3ce4b639408e16419edbabad8c9  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
