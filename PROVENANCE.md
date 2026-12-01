# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`3cbead78` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `3cbead78`.
Their SHA-256 at the copy:

```
d5210f6cb251d8ab5c0330bde5127768bcc00cdebecea37e0fb4ba3823bb9524  src/head.pas
215ae07c5b6cdcc68f4517ea1a18dbd61ff943bcb925bd8bee03e10fe2d96981  src/parse.pas
3d3dd0266cb7964fa9d810c1aa4dcf6695d6ceeaf1e2b26d4ed1eda34c48fd9b  src/scan.pas
a13f1b0a90b0a0030b6fa2d11c5cf7a5a331d804a26d039240a471dbb86036ee  src/types.pas
7c2d703e18bc5b4b48424981e8011e430d13823357988fbe0c64370e2573f524  src/vars.pas
7794169b25125653ab92a02658aebe6b4193e6a7360d936aa0247c1da66ba130  src/s32/const.pas
ed59b0a98133323ca97a67d9c33f1f2ee077433b432ad4b884083b054b058f4a  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
b59981976cccf88178b3b4f5b09a3d73ab77c3ce4b639408e16419edbabad8c9  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
