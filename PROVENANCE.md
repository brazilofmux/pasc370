# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`94d31c1b` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `ext`, `exterr`, `list`, `prt-verdicts.txt` | `pascal/tests/`, as of `94d31c1b`; `NAME.exp370`, `NAME.err370`, `NAME.skip370` and `exterr/fortactual` are this repository's own |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `94d31c1b`.
Their SHA-256 at the copy:

```
1ed015dcf7b7b65f34938588c1658088ed8050e700b4137974fa1981543ba73b  src/head.pas
e9bf22672a013f00dbd9f6eaf7b69412e4fa9acdc329fd917ece135d8aecf177  src/parse.pas
598371456301798d08f33700fea75cff6e00b6055b280319051f4bd4a4c5d73c  src/scan.pas
f8ea5dee2b5df8bdb040a63f914695748b7022ce68b77e304f6da85241d526ec  src/types.pas
61df0749cee732c12858cc332938316fb264d299bf4ebc6c1b7eafd218ab8713  src/vars.pas
a70be36c132fc08b3a326dddf3fb2328f0f50262738ed458890740acc2a7c118  src/s32/const.pas
305f3fe0b88d8c1bb663353a9cd7708facce7024531a9940484ca0ad7f683172  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
42bf984ae56a4f719514b28a7121922894268f6e7876a6d971ede2426ba5f4a6  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
