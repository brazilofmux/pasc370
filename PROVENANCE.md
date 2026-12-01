# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`e6a82db9` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `e6a82db9`.
Their SHA-256 at the copy:

```
d5210f6cb251d8ab5c0330bde5127768bcc00cdebecea37e0fb4ba3823bb9524  src/head.pas
176f6a852c19c094c418b43f50619b0fa0d5643ce5b21407762c894e822ad6dd  src/parse.pas
9d1bd91dcf3f493b1ba381b8bbc427334ce179b35a4efc309e0d3601fd429fd6  src/scan.pas
cf0329ccbf7adb71366c59c56d98f23ccaf0d82e2c617b7474e078430aba2572  src/types.pas
7508061b7b056d8624b3b18ca04bd47ad79f88c7695ac4f1ab3863029b9aeb4a  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
d4cb9f38a10ff62956f52f84bdb7d7d813fe0f27806244140d9206f4d273ab05  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
b59981976cccf88178b3b4f5b09a3d73ab77c3ce4b639408e16419edbabad8c9  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
