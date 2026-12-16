#!/bin/bash
# run-tests.sh [NAME ...] -- every tests/*/NAME.pas through pasc370, run on
# MVS (bench/run370.py, through tk5-run), its output held to NAME.exp.
# NAME.exp ends with "exit N": 0 for a clean end, 2 for a run-time error
# (the step's condition code 12 on MVS).  A test that must not compile has
# a NAME.err holding the message, and is only compiled.
# A NAME.exp370 beside NAME.exp is MVS's own answer, where EBCDIC or hex
# floating point make a legitimate difference; it wins.  So does a
# NAME.err370: a program S/370 must refuse (a real constant past hex
# floating point's range, for one).
#
# CLG=1 runs the programs the way a user on MVS does, through
# jcl/PASCLG.jcl (bench/clg-test.py): PASC370 compiles on the guest,
# IFOX00 assembles, IEWL links with PASCRT.  It installs `make mvs`'s
# package first.
set -uo pipefail
T="$(cd "$(dirname "$0")" && pwd)"
P="$(dirname "$T")"
"$P/build.sh" || exit 1
# a test goes to MVS on cards, where editors number columns 73-80
long="$(awk 'length($0) > 72 { print FILENAME ":" FNR }' "$T"/*/*.pas \
        $(ls "$T"/*/*.seg 2>/dev/null))"
if [ -n "$long" ]; then
    echo "run-tests.sh: test lines past column 72 (card images):"; echo "$long"
    exit 1
fi
make -s -C "$P" runtime || exit 1
CLG="${CLG:-0}"
if [ "$CLG" = 1 ]; then make -s -C "$P" mvs > /dev/null || exit 1; fi
OUT="$P/out/tests"
rm -rf "$OUT"; mkdir -p "$OUT"
pass=0; fail=0; skip=0
run=()
for src in "$T"/*/*.pas; do
    n="$(basename "${src%.pas}")"
    if [ $# -gt 0 ]; then
        hit=0; for a in "$@"; do [ "$a" = "$n" ] && hit=1; done
        [ $hit = 1 ] || continue
    fi
    d="$(dirname "$src")"
    # Turbo Pascal's tests: p7 is told so by {$MODE TURBO} before the
    # first line (TP itself refuses the directive), and they run from
    # that copy, which keeps the line numbers
    case "$d" in
        */tp|*/tperr|*/tp7)
            mkdir -p "$OUT/tp"
            if [ "$CLG" = 1 ] && [ ! -f "$d/$n.err" ] &&
               [ ! -f "$d/$n.err370" ]; then
                # on a card of its own: a card holds 80 columns (a
                # refusal is only compiled here, its line as it is)
                { printf '{$MODE TURBO}\n'; cat "$src"; } > "$OUT/tp/$n.pas"
            else
                { printf '{$MODE TURBO}'; cat "$src"; } > "$OUT/tp/$n.pas"
            fi
            ;;
    esac
    psrc="$src"; case "$d" in */tp|*/tperr|*/tp7) psrc="$OUT/tp/$n.pas" ;; esac
    # p7's verdict for SLOW-32 that S/370 does not share (fortran)
    if [ -f "$d/$n.skip370" ]; then skip=$((skip + 1)); continue; fi
    err="$d/$n.err"; [ -f "$d/$n.err370" ] && err="$d/$n.err370"
    if [ -f "$err" ]; then
        # a Turbo program that uses units: after their interfaces
        esrc="$psrc"
        if python3 -I "$P/bench/run370.py" --streams "$psrc" "$OUT/s.$n" > /dev/null 2>&1; then
            esrc="$OUT/s.$n/main.pas"
        fi
        "$P/out/pasc370" "$esrc" "$OUT/$n.asm" > "$OUT/$n.msg" 2>&1
        if grep -qF -- "$(cat "$err")" "$OUT/$n.msg" &&
           [ "$(tail -1 "$OUT/$n.asm")" != "* pasc370: 0 errors" ]; then
            pass=$((pass + 1))
        else
            echo "FAIL $n: wanted the message: $(cat "$err")"; cat "$OUT/$n.msg"
            fail=$((fail + 1))
        fi
        continue
    fi
    if [ "$CLG" = 1 ] && [ -f "$d/$n.dd" ]; then
        echo "skip $n: scratch DDs"; skip=$((skip + 1)); continue
    fi
    if [ "$CLG" = 1 ] && { [ -f "$d/$n.f" ] || [ -f "$d/$n.cbl" ]; }; then
        # the FORTRAN or COBOL is compiled on the host; CLG has none
        echo "skip $n: FORTRAN or COBOL"; skip=$((skip + 1)); continue
    fi
    if [ "$CLG" = 1 ] && awk 'length($0) > 80 { f = 1 } END { exit !f }' "$src"; then
        # a card holds 80 columns: this source cannot go in by DD *
        echo "skip $n: lines past column 80"; skip=$((skip + 1)); continue
    fi
    if [ "$CLG" = 1 ] && grep -q "$(printf '\t')" "$src"; then
        # Hercules' card reader makes blanks of a tab
        echo "skip $n: a tab in the source"; skip=$((skip + 1)); continue
    fi
    arg="$psrc"; [ -f "$d/$n.inp" ] && arg="$psrc:$d/$n.inp"
    run+=("$arg")
done
# the data sets the Turbo tests write go before the run, so no run
# depends on the last, and after it (bench/mvs-clean.py)
if [ ${#run[@]} -gt 0 ]; then
    python3 -I "$P/bench/mvs-clean.py" > "$OUT/clean-before.log" 2>&1
fi
# 12 steps a program (and one a scratch DD); a job takes 255
i=0
if [ "$CLG" = 1 ]; then
    python3 -I "$P/bench/clg-test.py" --out "$OUT" "${run[@]}" > "$OUT/clg.log" 2>&1
    i=${#run[@]}
fi
while [ $i -lt ${#run[@]} ]; do
    python3 -I "$P/bench/run370.py" --out "$OUT" "${run[@]:$i:18}" > "$OUT/batch$i.log" 2>&1
    mv "$OUT/job.out" "$OUT/batch$i.job" 2>/dev/null
    i=$((i + 18))
done
if [ ${#run[@]} -gt 0 ]; then
    python3 -I "$P/bench/mvs-clean.py" > "$OUT/clean-after.log" 2>&1
    cat "$OUT/clean-after.log"
fi
for arg in ${run[@]+"${run[@]}"}; do
    src="${arg%%:*}"; n="$(basename "${src%.pas}")"; d="$(dirname "$src")"
    tp=0
    if [ "$d" = "$OUT/tp" ]; then
        tp=1; d="$T/tp"; [ -f "$d/$n.pas" ] || d="$T/tperr"
        [ -f "$d/$n.pas" ] || d="$T/tp7"
    fi
    N="$(echo "$n" | tr a-z A-Z | tr -cd 'A-Z0-9' | cut -c1-8)"
    exp="$d/$n.exp"; [ -f "$d/$n.exp370" ] && exp="$d/$n.exp370"
    rc="$(cat "$OUT/$N.rc" 2>/dev/null)"
    case "$rc" in
        "cond 0000") code=0 ;;
        "cond 0012") code=2 ;;
        "PASC 0 ASM 0 LKED 0 GO 0") code=0 ;;
        "PASC 0 ASM 0 LKED 0 GO 12") code=2 ;;
        # any other: halt(n)'s, under (*$E+*)
        "cond "[0-9]*) code=$((10#${rc#cond })) ;;
        "PASC 0 ASM 0 LKED 0 GO "[0-9]*) code=$((10#${rc##* })) ;;
        *) code="($rc)" ;;
    esac
    # a Turbo program ends with its own code: TP's run-time error
    # number, or halt's
    case "$tp$rc" in
        "1cond "*) code=$((10#${rc#cond })) ;;
        "1PASC 0 ASM 0 LKED 0 GO "*) code=$((10#${rc##* })) ;;
    esac
    { cat "$OUT/$N.out" 2>/dev/null; echo "exit $code"; } > "$OUT/$n.got"
    # the printer path drops trailing blanks: compare without them; TP
    # gives a run-time error's address, p7 its line
    rterr='s/(Runtime error [0-9]+) at [^.]*\./\1./'
    sed -E -e 's/ *$//' -e "$rterr" "$exp" > "$OUT/$n.want"
    sed -i '' -E "$rterr" "$OUT/$N.out" 2>/dev/null
    { cat "$OUT/$N.out" 2>/dev/null; echo "exit $code"; } > "$OUT/$n.got"
    sed -i '' 's/ *$//' "$OUT/$n.got"
    # NAME.term: what SYSTERM must say (run-time errors, tracebacks);
    # CLG's harness does not keep SYSTERM
    if [ "$CLG" != 1 ] && [ -f "$d/$n.term" ]; then
        sed 's/ *$//' "$OUT/$N.SYSTERM" 2>/dev/null > "$OUT/$n.tgot"
        if ! cmp -s "$d/$n.term" "$OUT/$n.tgot"; then
            echo "FAIL $n (SYSTERM)"; diff "$d/$n.term" "$OUT/$n.tgot" | head -10
            fail=$((fail + 1)); continue
        fi
    fi
    if cmp -s "$OUT/$n.want" "$OUT/$n.got"; then
        pass=$((pass + 1))
    else
        echo "FAIL $n"; diff "$OUT/$n.want" "$OUT/$n.got" | head -10
        fail=$((fail + 1))
    fi
done
if [ $skip -gt 0 ]; then echo "$pass passed, $fail failed, $skip skipped"
else echo "$pass passed, $fail failed"; fi
[ $fail = 0 ]
