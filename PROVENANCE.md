# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`d0414321` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `d0414321`.
Their SHA-256 at the copy:

```
ee116ce7017320a555d7e533dc9cd351688ad4ef9cd07607fc35b9a7ef41cb27  src/head.pas
d9e4b3f25c383e8657145fff44080bdd1c7a0afe115198312d3e41d42f167c00  src/parse.pas
388ce59bd3e8e0e4cdd785d7eaa87f7eb3f09c48b8db9d11b2b9495432341621  src/scan.pas
f8ea5dee2b5df8bdb040a63f914695748b7022ce68b77e304f6da85241d526ec  src/types.pas
61df0749cee732c12858cc332938316fb264d299bf4ebc6c1b7eafd218ab8713  src/vars.pas
a70be36c132fc08b3a326dddf3fb2328f0f50262738ed458890740acc2a7c118  src/s32/const.pas
bbd3318bbd61a480732e0d995a416b054461f2bbc4728564d24e3061e39206da  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
42bf984ae56a4f719514b28a7121922894268f6e7876a6d971ede2426ba5f4a6  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
