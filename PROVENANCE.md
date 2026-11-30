# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`a775e8c8` on 2026-11-29. It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `prt-verdicts.txt` | `pascal/tests/`, as of `8cece5e2` (wrapped to 72 columns); `NAME.exp370` and `NAME.err370` are this repository's own |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `a775e8c8`.
Their SHA-256 at the copy:

```
4bbae266d5fee5d2e366fbb6e62b780e5ee06bce045c175383705721657f36a5  src/head.pas
ffd2c1554ab0ae5fb0ec16cdb85da05871292b73c48567ba13c513ebbdc444c3  src/parse.pas
273879bee19521eee15732f2bfd1624f955c637bfd9777c756a66923477eb039  src/scan.pas
1d30a901979b21aaa8c47812cc2af84fa34599b3be6ed605887380b7e149ff65  src/types.pas
50ef7f5eb0b2416785d621307aad8a821e7eac363b28239ff019ff58472f77c7  src/vars.pas
d1c2a0e68f6fd2b2f15888dbf19e47d415370df315b9d24f9f1e596a105d4bb7  src/s32/const.pas
d14540c3c7c76e0a9e2c45694168e239d16a420f6306c953b125f9f0836bd09c  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
77551fa4433fac9c5cea6c94273e9989a99dc2a6380fde19b2966f16755076f7  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
