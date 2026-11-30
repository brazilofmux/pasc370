# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`2253c952` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `2253c952`.
Their SHA-256 at the copy:

```
2951bab769e90fc73820f0bc518543ff4408fcda2b54bbfe8a833c5f9f8a65d3  src/head.pas
b735854b412035c6da20d21c3c9a335c02bace17e8d1601a832545c2e4b8b884  src/parse.pas
d17dc64d07be66277a39755ebb0d96d745ef51003db7f70619a8ab93322a08eb  src/scan.pas
8fd5ec81e828f634c32e6afe3e75f4df5d5258ab70d02ec49cfcf34f765061a2  src/types.pas
edf9b97e3bd9cc74a074dd277e138130f09b7f5e722f3521c046e83c724cd1f9  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
6b60ff912543fa1402533fc003d3e86c2fe7d73970b046f5c268860e8b3d0d27  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
c4dd4e2175a6118deee4496a5ef3b49d6d9a2caacfd909564639d933879bb583  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
