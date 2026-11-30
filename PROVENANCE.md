# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`d8e2bf9d` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `ext`, `exterr`, `list`, `prt-verdicts.txt` | `pascal/tests/`, as of `d0414321`; `NAME.exp370`, `NAME.err370`, `NAME.skip370` and `exterr/fortactual` are this repository's own |
| `units/` | `pascal/units/`: Turbo's Crt and Dos units, the same source (Crt's run-time is an ANSI terminal's, not MVS's) |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `d8e2bf9d`.
Their SHA-256 at the copy:

```
f45b41ad6f235ab584568d5bc243f28c375e1c6d9083e17a34cde9c0975679bd  src/head.pas
b51d846ec0da82bc4aff598515fe3b6a068dc75dea7892aaab3c3583e00b44ce  src/parse.pas
e5346bcca9da90429ef706e4baf3bae77abac53d496f12d7acf0b64cbf6b3288  src/scan.pas
b05d5e3a355645faac520e7fad27e9a0ec55646ab42e5f1a19174f8ea11fefc1  src/types.pas
a892eea0b3514a3dfb3f9d2d44530b8d5743d1ee45cd0eaa16afdec5793360ee  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
f17c08808e6c571bfd688fb5e28d6f229cabee1a426d3d8305531406016e212f  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
c4dd4e2175a6118deee4496a5ef3b49d6d9a2caacfd909564639d933879bb583  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
