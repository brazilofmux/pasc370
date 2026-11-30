/* dtoa_test.c -- the run-time's decimal conversions on the host, for
 * tests/host/dtoa.sh to hold to exact arithmetic.  Each argument is a
 * decimal literal; a line out gives the long HFP words p7d_hfp_from_
 * digits made of it, the exact digits p7d_hfp_digits gives back, F
 * editing with 3 and 0 decimals, and E editing to 15 digits. */
#include <stdio.h>
#include <string.h>
#include "../../runtime/p7dtoa.h"

int main(int argc, char **argv)
{
    int a;
    for (a = 1; a < argc; a++) {
        const char *s = argv[a];
        char dig[400], digits[260], f3[320], f0[320], mant[260];
        int nd = 0, e10 = 0, neg = 0, seen = 0, decpt, n, eneg = 0, ex = 0, e;
        unsigned hi, lo;
        if (*s == '-') { neg = 1; s++; }
        for (; *s && *s != 'E' && *s != 'e'; s++) {
            if (*s == '.') { seen = 1; continue; }
            if (nd == 0 && *s == '0') { if (seen) e10--; continue; }
            dig[nd++] = (char)(*s - '0');
            if (seen) e10--;
        }
        if (*s) {
            s++;
            if (*s == '-') { eneg = 1; s++; } else if (*s == '+') s++;
            for (; *s; s++) ex = ex * 10 + (*s - '0');
            e10 += eneg ? -ex : ex;
        }
        if (p7d_hfp_from_digits(dig, nd, e10, neg, &hi, &lo)) {
            printf("%s overflow\n", argv[a]);
            continue;
        }
        n = p7d_hfp_digits(hi, lo, digits, &decpt, &neg);
        digits[n] = 0;
        p7d_fmt_f_w(hi, lo, 3, f3);
        p7d_fmt_f_w(hi, lo, 0, f0);
        e = p7d_fmt_e_w(hi, lo, 15, mant, &neg);
        printf("%s %08X%08X %s %d %s %s %s %d\n", argv[a], hi, lo,
               n ? digits : "0", decpt, f3, f0, mant, e);
    }
    return 0;
}
