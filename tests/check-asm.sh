#!/bin/sh
# check-asm.sh [--update] -- every test program compiles to exactly the
# assembler committed beside it: tests/*/NAME.pas (those that compile;
# NAME.err and NAME.err370 are refusals, held by tests/host/errs.sh),
# tests/*/NAME.seg (a segment, NAME.seg.asm), bench/progs/NAME.pas and
# examples/*/NAME.pas,
# each with its NAME.asm.  And the compiler's own source compiles to the
# assembler whose SHA256 tests/pasc370.sha256 holds (75,000 lines, too
# many to commit): the cross compiler must give the same bytes on every
# host it is built on, as CI checks on each platform a release ships
# for.  Line ends are compared without carriage returns: Free Pascal on
# Windows writes CRLF.
#
# --update rewrites the committed files, for a deliberate change to the
# code generated (review the diff).
cd "$(dirname "$0")/.." || exit 2
P=out/pasc370
[ -x out/pasc370.exe ] && P=out/pasc370.exe
update=0
[ "${1:-}" = "--update" ] && update=1
tmp=out/check-asm.tmp
n=0; bad=0
one() {   # source, committed assembler
    src=$1
    # Turbo's tests are compiled as the harness runs them: with
    # {$MODE TURBO} before the first line; a program that uses units,
    # after their interfaces (bench/run370.py's stream), and each unit
    # on its own, its assembler beside its source
    case $1 in tests/tp/*|tests/tperr/*|tests/tp7/*)
        { printf '{$MODE TURBO}'; cat "$1"; } > out/check-asm.pas; src=out/check-asm.pas
        rm -rf out/check-asm.d
        # (Python on Windows ends its lines CRLF)
        if python3 -I bench/run370.py --streams "$src" out/check-asm.d > out/check-asm.raw; then
            tr -d '\r' < out/check-asm.raw > out/check-asm.units
            while read -r u f; do
                one1 "out/check-asm.d/$u.pas" "${f%.pas}.asm" "$f"
            done < out/check-asm.units
            src=out/check-asm.d/main.pas
        fi ;;
    esac
    one1 "$src" "$2" "$1"
}
one1() {  # what is compiled, committed assembler, the source named
    n=$((n+1))
    "$P" "$1" "$tmp.raw" > out/check-asm.msg 2>&1
    tr -d '\r' < "$tmp.raw" > "$tmp"
    if [ "$(tail -1 "$tmp")" != "* pasc370: 0 errors" ]; then
        echo "$3: does not compile"; sed 's/^/    /' out/check-asm.msg
        bad=$((bad+1)); return
    fi
    if [ $update = 1 ]; then cp "$tmp" "$2"; return; fi
    if [ ! -f "$2" ]; then echo "$3: no committed $2"; bad=$((bad+1)); return; fi
    if ! cmp -s "$tmp" "$2"; then
        echo "$3: differs from $2"; diff "$2" "$tmp" | head -10; bad=$((bad+1))
    fi
}
for f in tests/*/*.pas bench/progs/*.pas examples/*/*.pas; do
    b=${f%.pas}
    [ -f "$b.err" ] || [ -f "$b.err370" ] && continue
    # a test S/370 does not run (Crt's ANSI screens)
    [ -f "$b.skip370" ] && [ ! -f "$b.err" ] && continue
    one "$f" "$b.asm"
done
for f in tests/*/*.seg; do
    one "$f" "$f.asm"
done
# the compiler on itself
sha() { if command -v sha256sum > /dev/null; then sha256sum | cut -d' ' -f1
        else shasum -a 256 | cut -d' ' -f1; fi; }
n=$((n+1))
"$P" out/pasc370.pas "$tmp.raw" > out/check-asm.msg 2>&1
h=$(tr -d '\r' < "$tmp.raw" | sha)
if [ $update = 1 ]; then
    echo "$h  out/pasc370.pas compiled by itself" > tests/pasc370.sha256
elif [ "$h" != "$(cut -d' ' -f1 tests/pasc370.sha256)" ]; then
    echo "out/pasc370.pas: its assembler's SHA256 is $h, not tests/pasc370.sha256's"
    bad=$((bad+1))
fi
rm -rf "$tmp" "$tmp.raw" out/check-asm.msg out/check-asm.pas out/check-asm.d out/check-asm.units out/check-asm.raw
if [ $update = 1 ]; then echo "check-asm: $n assembler files written"; exit 0; fi
echo "check-asm: $n programs, $bad differ"
[ $bad = 0 ]
