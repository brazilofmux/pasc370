# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`e1e36244` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `e1e36244`.
Their SHA-256 at the copy:

```
08b2841d63abe15ac319f70bcae3ee3337c3b0d21859a9b5f804659b0f0a7daa  src/head.pas
5e15fb4d7486817978ef0bcd7c62d30131ac9d1bba55f3870e853852b2f1d344  src/parse.pas
cda26a1910877c01d719ac1a4ac72fe85a25d026e13dca2e561a5260ec210445  src/scan.pas
4690bfb865ab24af366ae937f3f8df2121299134697c90fdb6d4ed836fc16653  src/types.pas
3a3fef461adf5967e0b4ea03b69ecf1f106599e6d9de8582848c4511d68044bf  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
5e64f13b388497352359b8b42164260c07abbcc05eedab26e63adde2d02eb080  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
975dcb82f04b614d80a675afcdd58006c3ae67c88c14ca5d971b257cd892033a  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
