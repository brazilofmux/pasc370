/* p7rt.c -- the run-time library of pasc370, ISO 7185 Pascal for MVS 3.8j.
 *
 * C for libc370, built by cc370.  It is p7's run-time (ref/slow32/p7rt.c)
 * with the MVS differences: files are bound to DD names, sets are S/370's
 * bit order, the machine is big-endian, characters are EBCDIC, and the
 * program's stack is allocated here.
 *
 * The compiled program calls these with standard OS linkage, its register
 * 13 on CSAVE, a save area whose word 76 is the C stack (see
 * src/s370/gen.pas).  Arguments are words; a real takes two.
 *
 *   p7_init(argc, argv, input, output, csave, globals, size)
 *                            the program starts: CSAVE filled in, the
 *                            program-level variables zeroed; returns the
 *                            top of the Pascal stack
 *   p7_fbind(f, k, name, n)  program parameter k is f, bound to DD name
 *   p7_done()                the program ends normally: every file closed
 *   p7_err(code, line)       a run-time error; never returns (p7stub.asm's
 *                            P7ERRS calls it for the compiled code)
 *   the rest as p7's: p7_wri, p7_wrc, p7_wrb, p7_wrs, p7_wrr, p7_wln,
 *   p7_page, p7_rdi, p7_rdc, p7_rdr, p7_rdln, p7_reset, p7_rwrt, p7_get,
 *   p7_put, p7_eof, p7_eoln, p7_fbuf, p7_finit, p7_fcls, p7_new, p7_disp,
 *   p7_round, p7_trunc, p7_ln, p7_sqrt, p7_srng, p7_schk, p7_pack.
 *
 * Sets are 32 bytes, element k in byte k / 8 at mask 0x80 >> (k % 8).
 *
 * A file variable is 40 bytes the run-time owns (struct p7file), then the
 * buffer variable f^.  Zero bytes are a file not yet reset or rewritten.
 * Reading is lazy (ISO 7185 6.4.3.5).  A text file's line end reads as a
 * space with eoln true. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <math.h>
#include "p7dtoa.h"
#include "mvs/recovery.h"

typedef struct p7file {
    FILE *fp;
    int mode;       /* 0 none, 1 reading, 2 writing */
    int state;      /* reading: 0 f^ not filled, 1 filled, 2 at the end */
    int text;
    int size;       /* bytes in an element */
    int eoln;       /* text, filled: f^ is the space standing for a line end */
    int last;       /* text: the last character read was a line end (or none was);
                       writing: f^ has been given a value since the last put */
    int col;        /* text, writing: characters on the line so far */
    char dd[8];     /* the DD name it is bound to, blank-padded, or zeros */
    char *lbuf;     /* text, reading: the line, its trailing blanks dropped */
    int lpos;       /*   the next character's place in it; llen: its line end */
    int llen;
    int lcap;       /*   lbuf's size */
    char *mbuf;     /* a temporary file (no DD name): its bytes, in storage */
    int mlen;       /*   how many */
    int mcap;       /*   mbuf's size */
    int mpos;       /*   the next to read */
    int mem;        /* this is a temporary file */
    unsigned char buf[4];
} p7file;

#define HDR 80          /* the bytes before f^: filehdr in src/s370/const.pas */

/* a text file's f^ is a char, a word: its value in the last byte */
#define CH(f) ((f)->buf[3])

void p7_err(int code, int line);
static void memput(struct p7file *f, const char *s, int n);
static void lout(struct p7file *f, int nl);

extern void p7errs(void) __asm__("P7ERRS");
extern void p7stkov(void) __asm__("P7STKOV");
extern void p7spie(void) __asm__("P7SPIE");
extern int p7getv(int *area) __asm__("P7GETV");
extern void p7freem(char *addr, int len) __asm__("P7FREEM");
extern char p7code[] __asm__("PASCODE");

static p7file *p7_in, *p7_out;
static p7file *open_files[256];
static int nopen;
static int p7_abend(SDWA *sdwa, void *udata);
static void *hrealloc(void *p, int n);
static void hfree(void *p);

/* The stack and the heap share one area, as Stanford Pascal's did: the
   largest block the region gives, less RESERVE for libc370 (its file
   buffers, its messages).  The stack grows down from the top; the heap
   up from the bottom, its blocks kept on free lists by size when
   disposed.  Each side checks the other: a routine's prologue against
   CSAVE's limit word, which new keeps GUARD above the heap's top, and
   new against the stack pointer the call into C saved in CSAVE. */
#define RESERVE (512 * 1024)
#define GUARD 1024
#define NCLASS 128              /* blocks to 1K have a free list each */
static char *heap_hp, *heap_lo;
static int *p7_csave;
static unsigned *freel[NCLASS + 1];  /* by 8-byte size; [0]: larger */

#define BIAS 3072

/* PASRTAB, the program's routines (gen.pas wrtab): a count, then 40
   bytes each, the first and last address, the name's length and 31
   bytes of name.  A traceback walks the frames: a frame's R10 is its
   top less BIAS; at BIAS-20 is its caller's R10, at BIAS-12 its
   caller's code base R12, which lies in the caller's code. */
static const unsigned char *rtab;
static const int *ltab;         /* PASLTAB: return point, line; 0 ends */
static unsigned main_r10, stk_top;

static const unsigned char *rtfind(unsigned a)
{
    int i, n;
    const unsigned char *e;
    if (!rtab)
        return 0;
    a &= 0xFFFFFFu;
    n = *(const int *)rtab;
    for (i = 0, e = rtab + 4; i < n; i++, e += 40)
        if (a >= *(const unsigned *)e && a < *(const unsigned *)(e + 4))
            return e;
    return 0;
}

/* the line of the call that returns to ret, or 0 */
static int ltfind(unsigned ret)
{
    const int *p;
    ret &= 0xFFFFFFu;
    for (p = ltab; p && p[0]; p += 2)
        if ((unsigned)p[0] == ret)
            return p[1];
    return 0;
}

/* a line of the traceback: routine e, called (if ret) from the call
   returning to ret, n times in a row */
static void rtline(const char *how, unsigned ret, long n)
{
    const unsigned char *e = ret ? rtfind(ret) : 0;
    int line = ret ? ltfind(ret) : 0;
    fprintf(stderr, "pasc370:   %s ", how);
    if (e)
        fprintf(stderr, "%.*s", e[8], (const char *)e + 9);
    else
        fprintf(stderr, "a routine of a segment");
    if (line)
        fprintf(stderr, " at line %d", line);
    if (n > 1)
        fprintf(stderr, ", %ld times", n);
    fprintf(stderr, "\n");
}

static void traceback(unsigned r10, unsigned r12)
{
    const unsigned char *e;
    unsigned ret, last = 0;
    long n = 0;
    int lines = 0;
    e = rtfind(r12);
    fprintf(stderr, "pasc370:   in ");
    if (e)
        fprintf(stderr, "%.*s\n", e[8], (const char *)e + 9);
    else
        fprintf(stderr, "a routine of a segment\n");
    while (r10 != main_r10) {
        if (r10 + BIAS < (unsigned)heap_lo || r10 + BIAS > stk_top || (r10 & 3))
            return;
        /* the frame's caller: where it returns to (R14 at BIAS-4) */
        ret = *(unsigned *)(r10 + BIAS - 4) & 0xFFFFFFu;
        r10 = *(unsigned *)(r10 + BIAS - 20);
        if (n > 0 && ret == last) {
            n++;
            continue;
        }
        if (n > 0 && ++lines <= 20)
            rtline("called from", last, n);
        last = ret;
        n = 1;
    }
    if (n > 0 && ++lines <= 20)
        rtline("called from", last, n);
    if (lines > 20)
        fprintf(stderr, "pasc370:   ... %d more\n", lines - 20);
}

char *p7_init(int argc, char **argv, p7file *in, p7file *out,
              int *csave, char *glob, int globsize,
              const unsigned char *routines, const int *lines)
{
    char *stk = 0;
    int size = 0, area[2];
    (void)argc;
    (void)argv;
    if (globsize > 0)
        memset(glob, 0, (size_t)globsize);
    /* the largest area the region has; its first RESERVE bytes go back
       to libc370 */
    if (p7getv(area) == 0 && area[1] - RESERVE >= 262144) {
        p7freem((char *)area[0], RESERVE);
        stk = (char *)area[0] + RESERVE;
        size = area[1] - RESERVE;
    }
    if (!stk) {
        fprintf(stderr, "pasc370: no room for the stack\n");
        exit(12);
    }
    heap_lo = heap_hp = (char *)(((unsigned)stk + 7) & ~7u);
    p7_csave = csave;
    p7spie();
    estae(ESTAE_CREATE, (void *)p7_abend, 0);
    csave[144 / 4] = BIAS;
    csave[148 / 4] = (int)(heap_hp + GUARD);
    csave[152 / 4] = (int)p7errs;
    csave[156 / 4] = (int)p7stkov;
    p7_in = in;
    p7_out = out;
    in->fp = stdin;
    in->mode = 1;
    in->text = 1;
    in->size = 1;
    in->last = 1;
    out->fp = stdout;
    out->mode = 2;
    out->text = 1;
    out->size = 1;
    rtab = routines;
    ltab = lines;
    stk_top = ((unsigned)(stk + size)) & ~7u;
    main_r10 = stk_top - BIAS;
    return (char *)stk_top;
}

void p7_fbind(p7file *f, int k, const char *name, int n)
{
    (void)k;
    memset(f->dd, ' ', 8);
    memcpy(f->dd, name, (size_t)(n > 8 ? 8 : n));
}

/* reset(f, s) or rewrite(f, s) under (*$E+*): f is the DD s names,
   upper case, up to its first blank or 8 characters.  A file was in
   storage (no program parameter named it) until now: it is no longer */
void p7_fname(p7file *f, const char *name, int n)
{
    int i;
    memset(f->dd, ' ', 8);
    for (i = 0; i < n && i < 8 && name[i] != ' '; i++)
        f->dd[i] = (char)toupper((unsigned char)name[i]);
    if (f->dd[0] == ' ')
        p7_err(16, 0);
    if (f->mem) {
        hfree(f->mbuf);
        f->mbuf = 0;
        f->mem = 0;
        f->mlen = f->mcap = f->mpos = 0;
    }
}

static void forget(p7file *f)
{
    int i;
    for (i = 0; i < nopen; i++)
        if (open_files[i] == f) {
            open_files[i] = open_files[--nopen];
            return;
        }
}

void p7_fcls(p7file *f)
{
    lout(f, 0);
    if (f->fp && f->fp != stdin && f->fp != stdout)
        fclose(f->fp);
    if (f->lbuf)
        hfree(f->lbuf);
    if (f->mbuf)
        hfree(f->mbuf);
    forget(f);
    memset(f, 0, HDR);
}

void p7_finit(p7file *f)
{
    memset(f, 0, HDR);
}

/* an abend the program did not catch (out of time, cancelled, a
   system service failing...): what it wrote goes out first, then the
   abend goes on to end the step.  Program interrupts are the SPIE
   exit's (p7_pint) and never get here */
static int p7_abend(SDWA *sdwa, void *udata)
{
    static int busy;
    unsigned char *c = (unsigned char *)sdwa->SDWACMPC;
    unsigned sys = (c[0] << 4) | (c[1] >> 4);
    unsigned usr = ((c[1] & 15) << 8) | c[2];
    int i;
    (void)udata;
    if (busy)
        return 0;
    busy = 1;
    /* closed, not flushed: QSAM writes a block when it fills or at
       CLOSE, and the close the system does for an abending task loses
       the last one */
    for (i = 0; i < nopen; i++) {
        p7file *f = open_files[i];
        lout(f, 0);
        if (f->fp && f->fp != stdin && f->fp != stdout)
            fclose(f->fp);
        f->fp = 0;
    }
    if (p7_out)
        lout(p7_out, 0);
    fclose(stdout);
    if (sys)
        fprintf(stderr, "pasc370: the program ended with abend S%03X\n", sys);
    else
        fprintf(stderr, "pasc370: the program ended with abend U%04u\n", usr);
    fclose(stderr);
    return 0;               /* percolate: the abend ends the step */
}

void p7_done(void)
{
    estae(ESTAE_DELETE, 0, 0);
    while (nopen > 0)
        p7_fcls(open_files[0]);
    if (p7_out)
        lout(p7_out, 0);
    fflush(stdout);
}

static void wfile(p7file *f, int line)
{
    if (f->mode != 2)
        p7_err(13, line);
}

/* A temporary file -- a file variable no program parameter names -- is
   kept in storage: ISO 7185 leaves where to the implementation, and a
   data set would need space allocated and its records padded. */
static void memput(p7file *f, const char *s, int n)
{
    if (f->mlen + n > f->mcap) {
        while (f->mlen + n > f->mcap)
            f->mcap = f->mcap ? 2 * f->mcap : 1024;
        f->mbuf = hrealloc(f->mbuf, f->mcap);
        if (!f->mbuf)
            p7_err(9, 0);
    }
    memcpy(f->mbuf + f->mlen, s, (size_t)n);
    f->mlen += n;
}

static void fputc_(int c, p7file *f)
{
    char ch = (char)c;
    if (f->mem) memput(f, &ch, 1);
    else putc(c, f->fp);
}

static void fwrite_(const void *s, int n, p7file *f)
{
    if (f->mem) memput(f, s, n);
    else fwrite(s, 1, (size_t)n, f->fp);
}

static int fgetc_(p7file *f)
{
    if (f->mem)
        return f->mpos < f->mlen ? (unsigned char)f->mbuf[f->mpos++] : EOF;
    return getc(f->fp);
}

/* n bytes into s, or 0 if there are not n */
static int fread_(void *s, int n, p7file *f)
{
    if (f->mem) {
        if (f->mpos + n > f->mlen)
            return 0;
        memcpy(s, f->mbuf + f->mpos, (size_t)n);
        f->mpos += n;
        return 1;
    }
    return fread(s, 1, (size_t)n, f->fp) == (size_t)n;
}

/* every character of a text file's line goes through here, so that an
   empty line can be given a blank: a variable-length record cannot be
   empty, and libc370 drops an empty line */
/* A text file on a DD is written a line at a time: the line is gathered
   in lbuf and goes out with one fwrite, since a call into libc370 per
   character is dear (before libc370 2.5 each took an ENQ and a DEQ). */
static void lroom(p7file *f, int n)
{
    if (n > f->lcap) {
        while (n > f->lcap)
            f->lcap = f->lcap ? 2 * f->lcap : 256;
        f->lbuf = hrealloc(f->lbuf, f->lcap);
        if (!f->lbuf)
            p7_err(9, 0);
    }
}

static void outc(int c, p7file *f)
{
    if (f->mem)
        fputc_(c, f);
    else {
        lroom(f, f->col + 2);
        f->lbuf[f->col] = (char)c;
    }
    f->col++;
}

static void outn(const char *s, int n, p7file *f)
{
    if (n > 0) {
        if (f->mem)
            fwrite_(s, n, f);
        else {
            lroom(f, f->col + n + 1);
            memcpy(f->lbuf + f->col, s, (size_t)n);
        }
        f->col += n;
    }
}

/* the line gathered so far, out: with its line end if nl */
static void lout(p7file *f, int nl)
{
    if (f->mem || !f->fp || f->mode != 2)
        return;
    if (nl) {
        lroom(f, f->col + 1);
        f->lbuf[f->col++] = '\n';
    }
    if (f->col > 0)
        fwrite(f->lbuf, 1, (size_t)f->col, f->fp);
    f->col = 0;
}

static void pad(int n, p7file *f)
{
    while (n-- > 0)
        outc(' ', f);
}

static void width(int w)
{
    if (w < 1)
        p7_err(22, 0);
}

void p7_wri(int v, int w, p7file *f)
{
    char buf[12];
    unsigned u = v < 0 ? 0u - (unsigned)v : (unsigned)v;
    int n = 0;
    wfile(f, 0);
    width(w);
    do {
        buf[n++] = (char)('0' + u % 10);
        u /= 10;
    } while (u);
    if (v < 0)
        buf[n++] = '-';
    pad(w - n, f);
    while (n > 0)
        outc(buf[--n], f);
}

void p7_wrc(int c, int w, p7file *f)
{
    wfile(f, 0);
    width(w);
    pad(w - 1, f);
    outc(c, f);
}

void p7_wrs(const char *s, int n, int w, p7file *f)
{
    wfile(f, 0);
    width(w);
    if (w < n)
        n = w;
    pad(w - n, f);
    outn(s, n, f);
}

void p7_wrb(int b, int w, p7file *f)
{
    p7_wrs(b ? "True" : "False", b ? 4 : 5, w, f);
}

void p7_wln(p7file *f)
{
    wfile(f, 0);
    if (f->col == 0)
        outc(' ', f);
    if (f->mem) {
        fputc_('\n', f);
        f->col = 0;
    } else
        lout(f, 1);
}

void p7_page(p7file *f)
{
    wfile(f, 0);
    if (f->mem)
        fputc_('\f', f);
    else {
        lout(f, 0);
        putc('\f', f->fp);
    }
}

void p7_err(int code, int line)
{
    static const char *const msg[] = {
        "error",
        "no case constant matches the selector",
        "mod by a divisor that is not positive",
        "div by zero",
        "index out of range",
        "value out of range",
        "nil pointer dereferenced",
        "dispose of nil",
        "set element out of range",
        "out of memory: the heap has met the stack",
        "ln of a number not greater than zero",
        "sqrt of a negative number",
        "round of a number too large",
        "file not open for writing",
        "file not open for reading",
        "read past the end of a file",
        "cannot open the file",
        "a digit was expected",
        "integer too large",
        "integer overflow",
        "trunc of a number too large",
        "put with the file buffer undefined",
        "field width less than 1",
        "fraction digits less than 1",
        "reset of a file never written",
        "stack overflow: the stack has met the heap",
        "real too large",
    };
    if (p7_out)
        lout(p7_out, 0);
    fflush(stdout);
    fprintf(stderr, "pasc370: run-time error at line %d: %s\n", line,
            code >= 0 && code < (int)(sizeof msg / sizeof msg[0]) ? msg[code] : "error");
    /* the Pascal routine's registers: those its call into C saved in
       CSAVE (STM 14,12,12(13)) */
    if (p7_csave)
        traceback((unsigned)p7_csave[60 / 4], (unsigned)p7_csave[68 / 4]);
    exit(12);
}

/* a program interrupt (p7stub.asm's SPIE exit) */
void p7_pint(int code, char *inst, unsigned *regs)
{
    static const char *const name[] = {
        "", "operation", "privileged operation", "execute", "protection",
        "addressing", "specification", "data", "fixed-point overflow",
        "fixed-point divide", "decimal overflow", "decimal divide",
        "exponent overflow", "exponent underflow", "significance",
        "floating-point divide"
    };
    int i;
    if (p7_out)
        lout(p7_out, 0);
    fflush(stdout);
    fprintf(stderr, "pasc370: program interrupt %d (%s) at PASCODE+%X\n",
            code, code > 0 && code < 16 ? name[code] : "?",
            (unsigned)(inst - p7code));
    for (i = 0; i < 16; i++)
        fprintf(stderr, "R%-2d %08X%s", i, regs[i], i % 4 == 3 ? "\n" : "  ");
    traceback(regs[10], regs[12]);
    exit(12);
}

static void *heap_get(int n)
{
    unsigned need = ((unsigned)(n > 0 ? n : 1) + 7 & ~7u) + 8;
    unsigned k = need / 8;
    unsigned *b, **pp;
    char *sp;
    if (k <= NCLASS && freel[k]) {
        b = freel[k];
        freel[k] = (unsigned *)b[1];
        return b + 2;
    }
    if (k > NCLASS)
        for (pp = &freel[0]; *pp; pp = (unsigned **)&(*pp)[1])
            if ((*pp)[0] == need) {
                b = *pp;
                *pp = (unsigned *)b[1];
                return b + 2;
            }
    /* the stack pointer of the Pascal routine calling: the R9 its call
       into C saved in CSAVE (STM 14,12,12(13)) */
    sp = (char *)p7_csave[56 / 4];
    if (heap_hp + need + GUARD > sp)
        p7_err(9, 0);
    b = (unsigned *)heap_hp;
    heap_hp += need;
    p7_csave[148 / 4] = (int)(heap_hp + GUARD);
    b[0] = need;
    return b + 2;
}

void *p7_new(int n)
{
    return heap_get(n);
}

/* the run-time's own buffers (a text line, a temporary file) live on
   the same heap, not libc370's: its share of the region is small */
static void hfree(void *p)
{
    unsigned *b = (unsigned *)p - 2;
    unsigned k;
    if (!p)
        return;
    k = b[0] / 8;
    if (k > NCLASS)
        k = 0;
    b[1] = (unsigned)freel[k];
    freel[k] = b;
}

static void *hrealloc(void *p, int n)
{
    void *q = heap_get(n);
    if (p) {
        unsigned old = ((unsigned *)p)[-2] - 8;
        memcpy(q, p, old < (unsigned)n ? old : (size_t)n);
        hfree(p);
    }
    return q;
}

void p7_disp(void *p, int line)
{
    if (!p)
        p7_err(7, line);
    hfree(p);
}

void p7_srng(unsigned char *s, int lo, int hi, int line)
{
    int v;
    if (lo > hi)
        return;
    if (lo < 0 || hi > 255)
        p7_err(8, line);
    for (v = lo; v <= hi; v++)
        s[v >> 3] |= (unsigned char)(0x80 >> (v & 7));
}

void p7_schk(const unsigned char *s, int lo, int hi, int line)
{
    int v;
    for (v = 0; v < 256; v++)
        if (s[v >> 3] & (0x80 >> (v & 7)))
            if (v < lo || v > hi)
                p7_err(8, line);
}

/* ISO 7185 6.9.3.4: floating point is a sign (a minus or a space), a
   digit, a point, digits, "e", a sign, and the exponent; fixed point is a
   minus if negative, then the digits, d after the point.  Right-justified
   in w. */
void p7_wrr(double x, int w, int d, p7file *f)
{
    char buf[400], mant[260];
    int n, digits, e, neg, ae, k;
    width(w);
    if (d == -2147483647)
        d = -1;
    else if (d < 1)
        p7_err(23, 0);
    if (d < 0) {
        /* P5's form: a sign or a blank, d.ddd, e, a sign, two digits at
           least; as many digits as w leaves */
        digits = w - 7;
        if (digits < 1)
            digits = 1;
        if (digits > 240)
            digits = 240;
        e = p7d_fmt_e(x, digits + 1, mant, &neg);
        if (mant[0] != '0')
            e--;                        /* 0.d1d2.. * 10^e -> d1.d2.. */
        n = 0;
        buf[n++] = neg ? '-' : ' ';
        buf[n++] = mant[0];
        buf[n++] = '.';
        for (k = 1; k <= digits; k++)
            buf[n++] = mant[k];
        buf[n++] = 'e';
        buf[n++] = e < 0 ? '-' : '+';
        ae = e < 0 ? -e : e;
        if (ae >= 100)
            buf[n++] = (char)('0' + ae / 100);
        buf[n++] = (char)('0' + ae / 10 % 10);
        buf[n++] = (char)('0' + ae % 10);
    } else {
        if (d > 200)
            d = 200;
        p7d_fmt_f(x, d, buf);
        n = (int)strlen(buf);
    }
    wfile(f, 0);
    pad(w - n, f);
    outn(buf, n, f);
}

int p7_round(double x)
{
    double r = x < 0 ? -floor(-x + 0.5) : floor(x + 0.5);
    if (r > 2147483647.0 || r < -2147483647.0)
        p7_err(12, 0);
    return (int)r;
}

double p7_ln(double x)
{
    if (!(x > 0))
        p7_err(10, 0);
    return log(x);
}

double p7_sqrt(double x)
{
    if (x < 0)
        p7_err(11, 0);
    return sqrt(x);
}

/* arctan.  libc370 before 2.29 had an atan that did not come back for
   some negative arguments (mvslovers/libc370#675: -734.2 recursed until
   the C stack was gone); the argument is reduced here so that atan sees
   only 0..1, whichever libc370 is linked */
double p7_atan(double x)
{
    static const double halfpi = 1.57079632679489661923;
    if (x < 0)
        return -p7_atan(-x);
    if (x > 1)
        return halfpi - atan(1 / x);
    return atan(x);
}

int p7_trunc(double x)
{
    if (!(x < 2147483648.0 && x > -2147483648.0))
        p7_err(20, 0);
    return (int)x;
}

/* ---------------------------------------------------------------- files */

static void openf(p7file *f, int size, int text, int writing)
{
    char name[12];
    int i;
    if (f == p7_in || f == p7_out) {
        if (f->mode != (writing ? 2 : 1))
            p7_err(writing ? 13 : 14, 0);
        return;
    }
    if (f->dd[0] && f->dd[0] != ' ') {
        lout(f, 0);
        if (f->fp)
            fclose(f->fp);
        strcpy(name, "dd:");
        for (i = 0; i < 8 && f->dd[i] != ' '; i++)
            name[3 + i] = f->dd[i];
        name[3 + i] = 0;
        if (writing && !text && size > 0 && size <= 32760) {
            /* a file of records: one element a record, FB of its size,
               whatever the DD says, so that other programs (COBOL, a
               utility) read what Pascal wrote record for record */
            char mode[64];
            int blk = size >= 6144 ? size : 6144 / size * size;
            sprintf(mode, "wb,recfm=fb,lrecl=%d,blksize=%d", size, blk);
            f->fp = fopen(name, mode);
        } else
            f->fp = fopen(name, writing ? (text ? "w" : "wb")
                                        : (text ? "r" : "rb"));
        if (!f->fp)
            p7_err(16, 0);
    } else {
        if (!writing && !f->mem)
            p7_err(24, 0);
        f->mem = 1;
        if (writing)
            f->mlen = 0;
        f->mpos = 0;
    }
    forget(f);
    if (nopen < 256)
        open_files[nopen++] = f;
    f->mode = writing ? 2 : 1;
    f->state = 0;
    f->text = text;
    f->size = size;
    f->eoln = 0;
    f->last = !writing;
}

void p7_reset(p7file *f, int size, int text)
{
    openf(f, size, text, 0);
}

void p7_rwrt(p7file *f, int size, int text)
{
    openf(f, size, text, 1);
}

/* the next line of text file f into f->lbuf; 0 at the end of the file.
   Records on MVS are padded with blanks: a line's trailing blanks are not
   part of it.  A last line without a line end reads as if it had one. */
static int nextline(p7file *f)
{
    int c, n = 0;
    if (!f->mem) {
        /* a record at a time: fgets, as fgetc per character is dear */
        lroom(f, 256);
        if (!fgets(f->lbuf, f->lcap, f->fp))
            return 0;
        n = (int)strlen(f->lbuf);
        while (n > 0 && f->lbuf[n - 1] != '\n' && n == f->lcap - 1) {
            lroom(f, 2 * f->lcap);
            if (!fgets(f->lbuf + n, f->lcap - n, f->fp))
                break;
            n += (int)strlen(f->lbuf + n);
        }
        if (n > 0 && f->lbuf[n - 1] == '\n')
            n--;
    } else {
        c = fgetc_(f);
        if (c == EOF)
            return 0;
        while (c != EOF && c != '\n') {
            lroom(f, n + 1);
            f->lbuf[n++] = (char)c;
            c = fgetc_(f);
        }
    }
    while (n > 0 && f->lbuf[n - 1] == ' ')
        n--;
    f->llen = n;
    f->lpos = 0;
    return 1;
}

/* fill f^ if it is not */
static void fill(p7file *f)
{
    if (f->mode != 1)
        p7_err(14, 0);
    if (f->state != 0)
        return;
    if (!f->text) {
        if (fread_(f->buf, f->size, f))
            f->state = 1;
        else
            f->state = 2;
        return;
    }
    if (f->last) {
        if (!nextline(f)) {
            f->state = 2;
            return;
        }
        f->last = 0;
    }
    f->buf[0] = f->buf[1] = f->buf[2] = 0;
    if (f->lpos < f->llen) {
        CH(f) = (unsigned char)f->lbuf[f->lpos++];
        f->eoln = 0;
    } else {
        CH(f) = ' ';
        f->eoln = 1;
        f->last = 1;
    }
    f->state = 1;
}

void *p7_fbuf(p7file *f)
{
    if (f->mode == 1)
        fill(f);
    else if (f->mode == 2)
        f->last = 1;
    return f->buf;
}

int p7_eof(p7file *f)
{
    if (f->mode == 2)
        return 1;
    fill(f);
    return f->state == 2;
}

int p7_eoln(p7file *f)
{
    fill(f);
    if (f->state == 2)
        p7_err(15, 0);
    return f->eoln;
}

void p7_get(p7file *f)
{
    fill(f);
    if (f->state == 2)
        p7_err(15, 0);
    f->state = 0;
}

void p7_put(p7file *f)
{
    wfile(f, 0);
    if (!f->last)
        p7_err(21, 0);
    if (f->text) {
        if (CH(f) == '\n') {
            if (f->mem) { fputc_('\n', f); f->col = 0; } else lout(f, 1);
        } else
            outc(CH(f), f);
    }
    else
        fwrite_(f->buf, f->size, f);
    f->last = 0;
}

int p7_rdc(p7file *f)
{
    int c;
    fill(f);
    if (f->state == 2)
        p7_err(15, 0);
    c = CH(f);
    f->state = 0;
    return c;
}

void p7_rdln(p7file *f)
{
    fill(f);
    while (f->state != 2 && !f->eoln) {
        f->state = 0;
        fill(f);
    }
    if (f->state == 2)
        p7_err(15, 0);
    f->state = 0;
}

static void skipblanks(p7file *f)
{
    fill(f);
    while (f->state == 1 && CH(f) == ' ') {
        f->state = 0;
        fill(f);
    }
    if (f->state == 2)
        p7_err(15, 0);
}

static int peekc(p7file *f)
{
    fill(f);
    return f->state == 1 && !f->eoln ? CH(f) : -1;
}

static int isdig(int c)
{
    return c >= '0' && c <= '9';
}

int p7_rdi(p7file *f)
{
    int neg = 0, c, any = 0;
    unsigned v = 0;
    skipblanks(f);
    c = peekc(f);
    if (c == '+' || c == '-') {
        neg = c == '-';
        f->state = 0;
        c = peekc(f);
    }
    while (isdig(c)) {
        if (v > 214748364u || (v == 214748364u && (unsigned)(c - '0') > 7u + (unsigned)neg))
            p7_err(18, 0);
        v = v * 10 + (unsigned)(c - '0');
        any = 1;
        f->state = 0;
        c = peekc(f);
    }
    if (!any)
        p7_err(17, 0);
    return neg ? (int)(0u - v) : (int)v;
}

/* read a real: the digits gathered, then converted exactly and rounded
   to nearest (p7dtoa.c), as the compiler converts a real constant, so
   that reading 0.1 gives what the literal 0.1 does.  libc370's strtod
   truncates, as HFP arithmetic does (its FLT_ROUNDS is 0), and before
   2.29 lost positive exponents */
double p7_rdr(p7file *f)
{
    char dig[400];
    int nd = 0, c, intdigits = 0, neg = 0, e10 = 0, ex = 0, eneg = 0, any;
    unsigned int hi, lo;
    skipblanks(f);
    c = peekc(f);
#define NEXT() do { f->state = 0; c = peekc(f); } while (0)
    if (c == '+' || c == '-') {
        neg = c == '-';
        NEXT();
    }
    while (isdig(c)) {
        if (nd < 390) dig[nd++] = (char)(c - '0'); else e10++;
        intdigits++;
        NEXT();
    }
    if (!intdigits)
        p7_err(17, 0);
    if (c == '.') {
        NEXT();
        if (!isdig(c))
            p7_err(17, 0);
        while (isdig(c)) {
            if (nd < 390) {
                dig[nd++] = (char)(c - '0');
                e10--;
            }
            NEXT();
        }
    }
    if (c == 'e' || c == 'E') {
        NEXT();
        if (c == '+' || c == '-') {
            eneg = c == '-';
            NEXT();
        }
        any = 0;
        while (isdig(c)) {
            if (ex < 100000) ex = ex * 10 + (c - '0');
            any = 1;
            NEXT();
        }
        if (!any)
            p7_err(17, 0);
        e10 += eneg ? -ex : ex;
    }
#undef NEXT
    if (p7d_hfp_from_digits(dig, nd, e10, neg, &hi, &lo))
        p7_err(26, 0);
    return p7d_hfp_make(hi, lo);
}

/* pack and unpack: n elements of ss bytes to ds bytes.  Big-endian: a
   word's value is in its last byte */
void p7_pack(const unsigned char *src, unsigned char *dst, int n, int ss, int ds)
{
    int k;
    for (k = 0; k < n; k++, src += ss, dst += ds) {
        if (ss == ds)
            memcpy(dst, src, (size_t)ss);
        else if (ds == 1)
            *dst = src[ss - 1];
        else {
            memset(dst, 0, (size_t)ds);
            dst[ds - 1] = *src;
        }
    }
}
