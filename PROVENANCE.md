# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/`, published in
[slow32-public](https://github.com/brazilofmux/slow32-public)), taken at
the SLOW-32 tree's commit
`a8f5e0b2` on 2026-11-30 (first taken at `a775e8c8` on 2026-11-29). It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `a8f5e0b2`.
Their SHA-256 at the copy:

```
720f575eba17114044e4439a8f8c6958cee3ab348e47550104e3c3e62f5c690a  src/head.pas
393befaf8f3855291b51293ecf2c3fe9c8248d268d6f0fd51c477a3004f6158f  src/parse.pas
8dd44e60db16a0572427bfac49d4e8c972432aad84197c1c78465696bf81fe0b  src/scan.pas
cf0329ccbf7adb71366c59c56d98f23ccaf0d82e2c617b7474e078430aba2572  src/types.pas
03102921118d38f95db341a00105baa2fb252da4eb737b0da30262c3b3ab29ff  src/vars.pas
446da4a4ae33d3861234f1061c8b0c08c2383e8dbf09da0e06aa420a429b76d8  src/s32/const.pas
7876c4e42f3cb4965d597191f16d1ae344073290ea72ae2732a90dcfe2b9d909  src/s32/gen.pas
b7e3609c9adc5cfa6927c556dbd0422432b1cc7e75815d6bad739cc08b40d36d  src/s32/type.pas
f439edba9d8fc4f52ecdeb404bfeb5d921c107db37058a1cd58a2ce6a671bc87  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
