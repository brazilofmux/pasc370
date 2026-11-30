# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`1587c789` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `1587c789`.
Their SHA-256 at the copy:

```
2b3fce6b59da4332a553a0ebd16f11a076203c911cf1be2583ab7f24fdc107e8  src/head.pas
e7026a7f62dda965b42e3144c632488fccbd4b8bcac82edc756ce12ee6c9fd99  src/parse.pas
c82ac71f1f2f721e6e539c52dc4da68448c96e02ddb1cad2b9d356ae6987cee1  src/scan.pas
5934cc62bcecaaad7a98c70be484418cd67af9c9c507269364f5ddb5874398da  src/types.pas
a7904180ec79c8fe5b0ab22ed48a4ff59b5930db18b44e17bbc10565a21a5960  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
9cbefa5dfd79e7581bfa2bfb0a26c9e226e8eb67c148927137b32f334952f160  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
2f0f189b83ac2e55eda07f8508f3ee1846572a1680ed1c583604a53a918fcbfb  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
