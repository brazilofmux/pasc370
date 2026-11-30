# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/` in brazilofmux/slow-32), taken at commit
`46e055e2` on 2026-11-29. It is a copy, not a submodule: the S/370 port
must be able to change without breaking SLOW-32, and the other way
round. Front-end fixes are made in p7 first, gated there (the self-host
fixed point keeps both sides honest), and pulled here by hand; each pull
updates the commit and the table below.

| here | there |
|---|---|
| `src/head.pas`, `types.pas`, `vars.pas`, `scan.pas`, `parse.pas` | `pascal/src/` -- the front end, unchanged |
| `src/s32/` | `pascal/src/s32/` -- SLOW-32's code generator, kept as the reference the S/370 one is written against; not built here |
| `tests/m1` .. `m3err`, `l1`, `l1err`, `prt-verdicts.txt` | `pascal/tests/` |
| `ref/slow32/` | p7's run-time (`p7rt.c`), build and test scripts, and README, as they were: the reference for `runtime/` and `tests/` here |

`src/s370/` and `runtime/` are new here.

## Checking a copy

The copied files are byte-identical to their originals at `46e055e2`.
Their SHA-256 at the copy:

```
ec37e68bc5dc07d2e53d3fe32c0d86ecef7167bcee8d8b05f363ccfe674051e9  src/head.pas
049c65b16314c9b9e10da2984ad43124a317faea2911549c24ea096776a06b2b  src/parse.pas
7c98e5c66e819e5f2929ec9c244ca459d4ac5f3e493219d706d0a076373a8f10  src/scan.pas
7c918f01299501849e7f6a670cb7708feeeffb193094b0d6d2f03741d2a45f10  src/types.pas
cb7918db9b1a2cc100374b2b71512df680d991d4e448d78aa4dc46262bc6f18e  src/vars.pas
ea355e3e33ba3c2b589ad6c4853c19250df39ca4fbfaa668ba49a93ae4417bea  src/s32/const.pas
1a30394e3b29c61e2784357e7bd93e5c20de111e71bb6233bd69ea55e5010143  src/s32/gen.pas
4d3c901f50204d26ec858f9be3f20d61b99e140d48427fe1605d71f9c7bd825a  src/s32/type.pas
1ec88e60f2aa31282381a32a99f3cf453adb4c6fce69f8acb412fd45bd64035e  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
