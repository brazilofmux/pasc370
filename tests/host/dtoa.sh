#!/bin/sh
# dtoa.sh -- the run-time's decimal conversions (runtime/p7dtoa.c, built
# here with the host's C compiler) held to exact arithmetic, Python's
# Fraction: a literal or input becomes the nearest long HFP number, ties
# to even (or 0 below the smallest normalized one, as the machine's own
# underflow gives); its digits are exactly that number's; F editing
# rounds them half away from zero; E editing to 15 digits likewise.
set -e
cd "$(dirname "$0")/../.."
mkdir -p out
${CC:-cc} -O1 -o out/dtoa_test tests/host/dtoa_test.c runtime/p7dtoa.c
out/dtoa_test 0.1 1.0 1.5 -2.5 0.5 2.5 0.0625 16.0 3.14159265358979 \
    123.4565 999.9995 0.0005 -0.0005 1.0E-6 1.0E20 7.2E75 5.4E-79 0.5E-78 \
    123456789.0 0.99999999999999999 999999999999999.9 -0.000123456789 \
    0.666666666666666667 100099.999999737 1.234567890123456789012345678901234567890 \
    4.5035996273704960E15 9007199254740993.0 72057594037927935.0 \
    1.0E-75 6.0E-79 2.2250738585072014E-308 0 > out/dtoa.txt
python3 - <<'PY'
from fractions import Fraction as F
from decimal import Decimal
def hfp(words):
    hi, lo = int(words[:8], 16), int(words[8:], 16)
    frac, exp, neg = ((hi & 0xFFFFFF) << 32) | lo, (hi >> 24) & 0x7F, hi >> 31
    v = F(frac, 2 ** 56) * F(16) ** (exp - 64)
    return -v if neg else v, frac, exp
def nearest(x):
    """the nearest long HFP magnitude to x > 0, ties to even; None past the top"""
    e = 64
    while x >= F(16) ** (e - 64): e += 1
    while x < F(16) ** (e - 65): e -= 1
    # x in [16^(e-65), 16^(e-64)): fraction 56 bits
    m = x / F(16) ** (e - 64) * 2 ** 56
    q, r = divmod(m.numerator, m.denominator)
    if 2 * r > m.denominator or (2 * r == m.denominator and q % 2): q += 1
    if q == 2 ** 56: q, e = 2 ** 52, e + 1
    return q, e
def digits(v):
    """exact digits and decpt of v != 0: v = 0.d1d2.. * 10^decpt"""
    v = abs(v)
    d = 0
    while v >= 1: v /= 10; d += 1
    while v < F(1, 10): v *= 10; d -= 1
    s = ''
    while v:
        v *= 10; k = int(v); s += str(k); v -= k
    return s, d
def fixed(v, d):
    a = abs(v) * 10 ** d
    q, r = divmod(a.numerator, a.denominator)
    if 2 * r >= a.denominator: q += 1
    s = str(q).rjust(d + 1, '0')
    s = s[:len(s) - d] + '.' + s[len(s) - d:]
    return ('-' if v < 0 and q else '') + s
bad = n = 0
for line in open('out/dtoa.txt'):
    f = line.split()
    n += 1
    lit = F(Decimal(f[0]))
    if f[1] == 'overflow':
        print('overflow:', f[0]); bad += 1; continue
    v, frac, exp = hfp(f[1])
    err = []
    if lit == 0:
        if v != 0: err.append('zero')
    else:
        if v == 0:
            if abs(lit) >= F(16) ** -65: err.append('flushed to 0 above the smallest')
        else:
            q, e = nearest(abs(lit))
            if (frac, exp) != (q, e) or (v < 0) != (lit < 0): err.append(f'not nearest: want {q:014X} e{e}')
    if v != 0:
        s, d = digits(v)
        if (f[2], int(f[3])) != (s, d): err.append('digits')
    elif (f[2], f[3]) != ('0', '0'): err.append('digits of 0')
    if f[4] != fixed(v, 3): err.append(f'F3 {f[4]} want {fixed(v, 3)}')
    if f[5] != fixed(v, 0): err.append(f'F0 {f[5]} want {fixed(v, 0)}')
    if v != 0:
        s, d = digits(v)
        s = s.ljust(16, '0')
        m = int(s[:15]) + (1 if int(s[15]) >= 5 and len(s) > 15 else 0)
        # half away from zero on the exact digits, a carry moving the point
        dd = d
        if m == 10 ** 15: m, dd = 10 ** 14, d + 1
        if (f[6], int(f[7])) != (str(m), dd): err.append(f'E15 {f[6]} {f[7]} want {m} {dd}')
    if err:
        bad += 1; print(f[0], '; '.join(err))
print(f'dtoa: {n} conversions, {bad} wrong')
raise SystemExit(1 if bad else 0)
PY
