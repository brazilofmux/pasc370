# Provenance

The front end here is a copy of p7, the ISO 7185 Pascal compiler in the
SLOW-32 tree (`pascal/` in brazilofmux/slow-32), taken at commit
`6274c9e2` on 2026-11-29. It is a copy, not a submodule: the S/370 port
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

The copied files are byte-identical to their originals at `6274c9e2`.
Their SHA-256 at the copy:

```
2e8f185fec43dae9715effdf3285b1068c39a9cbe54663c85914e5e0bfed5cb1  src/head.pas
ac97a5b196ac03128c9546e5d240b5aa96d2f1608da3c89cb3a834ea48278acf  src/parse.pas
e23e539f495794da3ba82b70baddaeb876376ad730c789e31fa3a43db80a27e2  src/scan.pas
7c918f01299501849e7f6a670cb7708feeeffb193094b0d6d2f03741d2a45f10  src/types.pas
cb7918db9b1a2cc100374b2b71512df680d991d4e448d78aa4dc46262bc6f18e  src/vars.pas
ea355e3e33ba3c2b589ad6c4853c19250df39ca4fbfaa668ba49a93ae4417bea  src/s32/const.pas
ffe188e379305e81534833364fdcb49ab8972ba39d0dca8d90bac4d344c1caa4  src/s32/gen.pas
4d3c901f50204d26ec858f9be3f20d61b99e140d48427fe1605d71f9c7bd825a  src/s32/type.pas
1ec88e60f2aa31282381a32a99f3cf453adb4c6fce69f8acb412fd45bd64035e  src/s32/var.pas
```

To see what p7 has changed since:

    for f in head types vars scan parse; do
      diff src/$f.pas ../slow-32/pascal/src/$f.pas
    done
