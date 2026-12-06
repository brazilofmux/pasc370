# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`120775e4` on 2026-12-06 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `120775e4`.
Their SHA-256 at the copy:

```
6b8b28e566940caa675dd42c4786a4ddc3e634208b96cb5851e4d087d8b2b7d2  src/head.pas
40b604c9c8bec784650bb81ec17d801defb73f1b5857ba46401d22dd8d701cf5  src/parse.pas
9f717477e7bfdf0da3449ac8efcfee2839ea8d2d057e7ca25b954058623228d9  src/scan.pas
e5a5529fcfb233d6d07c1b639241d35c2bcacf3488e238f3b7490baf84fde97d  src/types.pas
5db0499abdede08d7c7efdba04c7a36996fea9ea2ba216f3827dab8777c1e694  src/vars.pas
7794169b25125653ab92a02658aebe6b4193e6a7360d936aa0247c1da66ba130  src/s32/const.pas
2bea5f96e9fe2d184c188e84c2a73fe8dcf52c15aafb3c226a4f019c1cbd6aeb  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
b59981976cccf88178b3b4f5b09a3d73ab77c3ce4b639408e16419edbabad8c9  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
