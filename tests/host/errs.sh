#!/bin/sh
# errs.sh -- every program that must not compile (tests/*/NAME.err, or
# NAME.err370 where S/370's verdict is its own) is refused, with the
# message the file holds, and writes no assembler that says 0 errors.
cd "$(dirname "$0")/../.." || exit 2
P=out/pasc370
[ -x out/pasc370.exe ] && P=out/pasc370.exe
n=0; bad=0
for f in tests/*/*.pas; do
    b=${f%.pas}
    e=$b.err; [ -f "$b.err370" ] && e=$b.err370
    [ -f "$e" ] || continue
    # a verdict S/370 does not share (p7's fortran refusal)
    [ -f "$b.skip370" ] && [ ! -f "$b.err370" ] && continue
    n=$((n+1))
    src=$f
    case $f in tests/tp/*|tests/tperr/*|tests/tp7/*)
        { printf '{$MODE TURBO}'; cat "$f"; } > out/errs.pas; src=out/errs.pas ;;
    esac
    rm -rf out/errs.d
    if python3 -I bench/run370.py --streams "$src" out/errs.d > /dev/null 2>&1; then
        src=out/errs.d/main.pas
    fi
    "$P" "$src" out/errs.asm > out/errs.msg 2>&1
    if ! tr -d '\r' < out/errs.msg | grep -qF -- "$(tr -d '\r' < "$e")" ||
       [ "$(tail -1 out/errs.asm | tr -d '\r')" = "* pasc370: 0 errors" ]; then
        echo "$f: wanted the message: $(cat "$e")"; sed 's/^/    /' out/errs.msg
        bad=$((bad+1))
    fi
done
rm -f out/errs.asm out/errs.msg
echo "errs: $n refusals, $bad wrong"
[ $bad = 0 ]
