/* p7dtoa.h -- exact HFP to decimal, see p7dtoa.c.  The asm labels
 * keep cc370 from mangling these to one eight-character name. */
#ifndef P7DTOA_H
#define P7DTOA_H

/* The exact decimal digits of the long HFP number (hi, lo): no leading
 * or trailing zeros, value = 0.d1d2...dn * 10^decpt.  Returns n, 0 for
 * zero.  digits must hold 260 characters. */
int p7d_hfp_digits(unsigned int hi, unsigned int lo, char *digits, int *decpt, int *neg) __asm__("P7DDIG");

/* Round a digit string to keep digits, half up; returns the new count
 * and moves the point when a carry runs off the front. */
int p7d_round_digits(char *digits, int nd, int keep, int *decpt) __asm__("P7DRND");

/* E editing: nsig significant digits (zero-padded) into mant, the
 * value being 0.mant * 10^(returned exponent). */
int p7d_fmt_e_w(unsigned int hi, unsigned int lo, int nsig, char *mant, int *neg) __asm__("P7DEW");
int p7d_fmt_e(double v, int nsig, char *mant, int *neg) __asm__("P7DE");

/* F editing: [-]iii.fff with d decimals into out (at least 300 bytes). */
void p7d_fmt_f_w(unsigned int hi, unsigned int lo, int d, char *out) __asm__("P7DFW");
void p7d_fmt_f(double v, int d, char *out) __asm__("P7DF");

/* The double with these two words. */
double p7d_hfp_make(unsigned int hi, unsigned int lo) __asm__("P7DMAKE");

/* The long HFP number nearest dig[0..nd-1] (digit values) * 10^e10,
 * rounded to even: 0, or 1 if too large. */
int p7d_hfp_from_digits(const char *dig, int nd, int e10, int neg,
                        unsigned int *hi, unsigned int *lo) __asm__("P7DHFP");

#endif
