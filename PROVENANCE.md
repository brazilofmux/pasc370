# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`bd0547c4` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `ext`, `exterr`, `list`, `prt-verdicts.txt` | `pascal/tests/`, as of `d0414321`; `NAME.exp370`, `NAME.err370`, `NAME.skip370` and `exterr/fortactual` are this repository's own |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `bd0547c4`.
Their SHA-256 at the copy:

```
128c517cff7e831ea45f4c15e3dc3657171c0c00c5265b7d734f382069f3c461  src/head.pas
2ef27b08dcfdf0468819f6e3fe929b3e4f670f5d44f35f89c415297178536b41  src/parse.pas
844f90c9dd8a7d856be757e89b5fb0808ac8905913cdaca8e2ce9d9be097b1a1  src/scan.pas
f86d6ae872fcc2d2f9ac4eb27066f81eea448ae942041e8849f25d4e936a1fd2  src/types.pas
e3ac82a7329fb6bbb14a61d0bafe01b843ae1420575ef2b0c1a36823d6dd239a  src/vars.pas
a70be36c132fc08b3a326dddf3fb2328f0f50262738ed458890740acc2a7c118  src/s32/const.pas
37e212a09d86d95e62a2a0fcab76e6a3bc5ae79c00c0b27d2f7ba591e55d4802  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
42bf984ae56a4f719514b28a7121922894268f6e7876a6d971ede2426ba5f4a6  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
