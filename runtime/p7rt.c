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
#include <time.h>
#include "p7dtoa.h"
#include "mvs/recovery.h"
#include "mvs/racf.h"
#include "mvs/dslist.h"

typedef struct p7file {
    FILE *fp;
    int mode;       /* 0 none, 1 reading, 2 writing */
    int state;      /* reading: 0 f^ not filled, 1 filled, 2 at the end */
    int text;
    int size;       /* bytes in an element */
    int eoln;       /* text, filled: f^ is the space standing for a line end
                       (Turbo: 2 one that is a CR alone) */
    int last;       /* text: the last character read was a line end (or none was);
                       writing: f^ has been given a value since the last put;
                       Turbo, mode 3: 2 opened to read only (FileMode 0) */
    int col;        /* text, writing: characters on the line so far */
    char dd[8];     /* the DD name it is bound to, blank-padded, or zeros */
    char *lbuf;     /* text, reading: the line, its trailing blanks dropped */
    int lpos;       /*   the next character's place in it; llen: its line end */
    int llen;
    int lcap;       /*   lbuf's size */
    char *mbuf;     /* a temporary file (no DD name): its bytes, in storage */
    int mlen;       /*   how many; a device driver's file, reading: its
                         line's end, 0 CR LF or LF, 1 a CR alone, 2 none */
    int mcap;       /*   mbuf's size */
    int mpos;       /*   the next to read */
    int mem;        /* this is a temporary file */
    unsigned char buf[4];
} p7file;

#define HDR 80          /* the bytes before f^: filehdr in src/s370/const.pas */

/* a text file's f^ is a char, a word: its value in the last byte */
/* a text file's buffer character: the low-order byte of a word, as an
   ISO char is; in Turbo mode a char is a byte, the first */
static int turbo;
#define CH(f) ((f)->buf[turbo ? 0 : 3])

/* Turbo's I/O errors do not end the program: the routine sets inoutres
   and returns, later I/O does nothing until IOResult has been asked, and
   under $I+ the compiled code calls p7_iochk after each operation.  ISO
   7185's end it at once.  ioerr says which; it returns 1 */
short p7_inoutres __asm__("P7IORES");   /* Turbo's InOutRes */
#define inoutres p7_inoutres
void p7_err(int code, int line);
/* what an error is about, when the message alone does not say (the
   file that cannot be opened), or empty */
static char p7_errname[64];

static int ioerr(int iso, int tp, int line)
{
    if (!turbo)
        p7_err(iso, line);
    if (!inoutres)
        inoutres = tp;
    return 1;
}

/* a pending Turbo I/O error: the operation is not done */
#define PENDING (turbo && inoutres)

/* Turbo's System variables the run-time keeps: FileMode (how reset
   opens a typed or untyped file), ExitProc (the exit procedures'
   chain), ExitCode and ErrorAddr (what they are told).  The generator
   reaches them by these names (gcvar) */
unsigned char p7_filemode __asm__("P7FMODE") = 2;
void *p7_exitproc __asm__("P7EXPROC") = 0;
short p7_exitcode __asm__("P7EXCODE") = 0;
void *p7_erroraddr __asm__("P7ERADDR") = 0;
int p7_randseed __asm__("P7RSEED") = 0;  /* RandSeed: units share it */
void *p7_heaperror __asm__("P7HEAPER") = 0;  /* HeapError */

/* a parameterless Pascal routine called from C: p7stub.asm's P7CALLP
   gives it CSAVE and the Pascal stack the last call into C left */
extern void p7callp(void *proc, int *csave) __asm__("P7CALLP");
extern int p7callf(void *proc, int *csave, int arg) __asm__("P7CALLF");
static int *p7_csave;
static int dying;               /* ending with a run-time error */

/* the exit procedures, each taken off the chain before it is called,
   so that one may put the next back */
static void exitprocs(void)
{
    while (p7_exitproc) {
        void *p = p7_exitproc;
        p7_exitproc = 0;
        p7callp(p, p7_csave);
    }
}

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
static int stdnamed;    /* E+ named input (1), output (2) */
static int p7_argc;
static char **p7_argv;
static int fill(p7file *f);
static void tunname(p7file *f);
static void tunrange(const char *lo, const char *hi);

/* Turbo's file records (p7 S5).  In Turbo mode a file variable begins
   with TP's record, TextRec's layout (a FileRec is its first 128
   bytes), and the run-time is given the address past it.  Its words
   and pointers are this machine's, big-endian, as the program's own
   FileRec and TextRec fields read them. */
#define TPREC 256
#define TP_HANDLE 0
#define TP_MODE 2
#define TP_SIZE 4           /* BufSize, or a FileRec's RecSize */
#define TP_PRIV 6           /* p7's: 1, a device driver's file */
#define TP_BPOS 8
#define TP_BEND 10
#define TP_BPTR 12
#define TP_OPEN 16
#define TP_INOUT 20
#define TP_FLUSH 24
#define TP_CLOSE 28
#define TP_NAME 48
#define TP_BUF 128
enum { fmClosed = 0xD7B0, fmInput, fmOutput, fmInOut };

static unsigned char *tprec(p7file *f)
{
    return (unsigned char *)f - TPREC;
}

static unsigned tpw(p7file *f, int o)
{
    unsigned short v;
    memcpy(&v, tprec(f) + o, 2);
    return v;
}

static void tpsetw(p7file *f, int o, unsigned v)
{
    unsigned short w = (unsigned short)v;
    memcpy(tprec(f) + o, &w, 2);
}

static void *tpp(p7file *f, int o)
{
    void *p;
    memcpy(&p, tprec(f) + o, sizeof p);
    return p;
}

static void tpsetp(p7file *f, int o, void *p)
{
    memcpy(tprec(f) + o, &p, sizeof p);
}

static int tpdrv(p7file *f);
static void drvclose(p7file *f);
static void drvput(p7file *f, int c);
static int drvget(p7file *f);
static int drvopen(p7file *f, int writing);
static void tpstd(p7file *f, unsigned mode);
static void tpopened(p7file *f, int writing);
static void tpassign(p7file *f, const char *name);
static void tpfollow(p7file *f);
static int rafile(p7file *f);
static int readonly(p7file *f);
void p7_done(void);
static void *hrealloc(void *p, int n);
static void hfree(void *p);

/* The stack and the heap share one area, as Stanford Pascal's did: the
   largest block the region gives, less RESERVE for libc370 (its file
   buffers, its messages).  The stack grows down from the top; the heap
   up from the bottom, its blocks kept on free lists by size when
   disposed.  Each side checks the other: a routine's prologue against
   CSAVE's limit word, which new keeps GUARD above the heap's top, and
   new against the stack pointer the call into C saved in CSAVE. */
#define INUSE 0x50374842        /* a block's second word while it is given
                                   out (free: the next free one) */
#define RESERVE (512 * 1024)
#define GUARD 1024
#define NCLASS 128              /* blocks to 1K have a free list each */
static char *heap_hp, *heap_lo;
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
    p7_argc = argc;
    p7_argv = argv;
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
    stdnamed |= f == p7_in ? 1 : f == p7_out ? 2 : 0;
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

static void closefile(p7file *f)
{
    if (tpdrv(f) && f->mode != 0)
        drvclose(f);
    lout(f, 0);
    if (f->fp && f->fp != stdin && f->fp != stdout)
        fclose(f->fp);
    if (f->lbuf)
        hfree(f->lbuf);
    if (f->mbuf)
        hfree(f->mbuf);
    forget(f);
    tunname(f);
    memset(f, 0, HDR);
}

/* the storage from lo up to hi is about to be something else: the files
   in it closed, and their names given back */
static void closerange(const char *lo, const char *hi)
{
    int i;
    for (i = 0; i < nopen;)
        if ((const char *)open_files[i] >= lo &&
            (const char *)open_files[i] < hi)
            closefile(open_files[i]);   /* the last one is at i now */
        else
            i++;
    tunrange(lo, hi);
}

/* a local variable of n bytes, a file or with files in it, made and
   gone */
void p7_finit(char *v, int n)
{
    memset(v, 0, (size_t)n);
}

void p7_fcls(char *v, int n)
{
    closerange(v, v + n);
}

/* a goto out of a routine, to where the stack pointer is sp: the files
   in the frames between (from the R9 this call saved) are gone */
void p7_fgoto(char *sp)
{
    closerange((char *)p7_csave[56 / 4], sp);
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
    if (turbo)
        exitprocs();
    estae(ESTAE_DELETE, 0, 0);
    while (nopen > 0)
        closefile(open_files[0]);
    if (p7_out)
        lout(p7_out, 0);
    fflush(stdout);
}

/* 0 if f may be written; else the error, and 1 */
static int wfile(p7file *f, int line)
{
    if (PENDING)
        return 1;
    if (f->mode == 2 || (turbo && f->mode == 3))
        return 0;
    return ioerr(13, 105, line);
}

/* A temporary file -- a file variable no program parameter names -- is
   kept in storage: ISO 7185 leaves where to the implementation, and a
   data set would need space allocated and its records padded. */
static void memput(p7file *f, const char *s, int n)
{
    if (f->mcap < 0)
        return;                     /* NUL: written to nothing */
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

/* Turbo: a CR the program writes into a text file ends the line (the
   record), and an LF after it is passed over; an LF alone ends it too.
   So what TP would write as CR LF is a record on MVS.  eoln, which a
   file being written does not use, holds "the last was a CR" */
#define TCR 0x0D
static int islf(int c)
{
    return c == 0x25 || c == 0x15 || c == 0x0A;
}

static void outc(int c, p7file *f)
{
    if (tpdrv(f)) {                 /* a program's device driver */
        drvput(f, c);
        return;
    }
    if (turbo && f->text && !f->mem && f->mode == 2) {
        if (c == TCR || (islf(c) && !f->eoln)) {
            /* an empty line is a blank, as writeln makes it: libc370
               drops an empty record */
            if (f->col == 0)
                outc(' ', f);
            lout(f, 1);
            f->eoln = c == TCR;
            return;
        }
        if (islf(c) && f->eoln) {
            f->eoln = 0;
            return;
        }
        f->eoln = 0;
    }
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
    if (turbo && f->text && (tpdrv(f) || !f->mem) && f->mode == 2) {
        while (n-- > 0)
            outc((unsigned char)*s++, f);
        return;
    }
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
    if (w < 1 && !turbo)      /* Turbo takes 0 as "as wide as it needs" */
        p7_err(22, 0);
}

void p7_wri(int v, int w, p7file *f)
{
    char buf[12];
    unsigned u = v < 0 ? 0u - (unsigned)v : (unsigned)v;
    int n = 0;
    if (wfile(f, 0))
        return;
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
    if (wfile(f, 0))
        return;
    width(w);
    pad(w - 1, f);
    outc(c, f);
}

void p7_wrs(const char *s, int n, int w, p7file *f)
{
    if (wfile(f, 0))
        return;
    width(w);
    if (w < n && !turbo)      /* Turbo writes the whole string */
        n = w;
    pad(w - n, f);
    outn(s, n, f);
}

/* BP 7's zero-based char array: its characters up to a #0 */
void p7_wrz(const char *s, int n, int w, p7file *f)
{
    int k = 0;
    while (k < n && s[k])
        k++;
    p7_wrs(s, k, w, f);
}

/* BP 7's write of a PChar: its characters up to the #0, in w */
void p7_wrpc(const char *p, int w, p7file *f)
{
    p7_wrs(p ? p : "", p ? (int)strlen(p) : 0, w, f);
}

/* the case is implementation-defined; P5's is kept, and Turbo's */
void p7_wrb(int b, int w, p7file *f)
{
    if (turbo)
        p7_wrs(b ? "TRUE" : "FALSE", b ? 4 : 5, w, f);
    else
        p7_wrs(b ? "True" : "False", b ? 4 : 5, w, f);
}

void p7_wln(p7file *f)
{
    if (wfile(f, 0))
        return;
    if (tpdrv(f)) {                 /* a driver sees TP's CR LF */
        drvput(f, 13);
        drvput(f, 10);
        return;
    }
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
    if (wfile(f, 0))
        return;
    if (tpdrv(f))
        drvput(f, '\f');
    else if (f->mem)
        fputc_('\f', f);
    else {
        lout(f, 0);
        putc('\f', f->fp);
    }
}

/* ---------------------------------------------------------- Turbo Pascal

   p7's Turbo mode (docs/plans/turbo.md in slow32-public): after p7_init
   a Turbo program calls p7_mode(1), and the run-time writes as TP 5.5
   does, reports its errors by Turbo's numbers, and keeps Turbo's strings:
   a length byte, then up to 255 characters, d holding at most max. */

static int n87;          /* $N+: reals written as the 8087's */

void p7_mode(int m)
{
    turbo = m & 1;
    n87 = (m & 2) != 0;
    if (turbo) {                    /* input and output, TP's records */
        tpstd(p7_in, fmInput);
        tpstd(p7_out, fmOutput);
    }
}

/* Turbo's halt: the files closed, the program ended with return code c */
static void tpfail(int code, int line);

/* Move and FillChar.  Compiled code calls these, not libc's memmove
   and memset: PASCRT gives libc's names a private spelling, so that a
   program's own MEMSET cannot take the library's calls (mkrtlib.py) */
void p7_move(void *d, const void *s, int n)
{
    if (n > 0)
        memmove(d, s, (size_t)n);
}

void p7_fill(void *d, int v, int n)
{
    if (n > 0)
        memset(d, v, (size_t)n);
}

/* Turbo's RunError(code): a run-time error of the program's own */
void p7_runer(int code, int line)
{
    tpfail(code, line);
}

void p7_halt(int code)
{
    p7_exitcode = (short)code;
    p7_erroraddr = 0;
    p7_done();
    exit(p7_exitcode);
}

/* a Turbo run-time error: the exit procedures told of it (ExitCode and
   ErrorAddr), which may clear ErrorAddr to say it has been dealt with;
   then the message, on output, and the return code */
static void tpfail(int code, int line)
{
    dying = 1;
    if (p7_out)
        lout(p7_out, 0);
    p7_exitcode = (short)code;
    p7_erroraddr = (void *)(line ? line : 1);
    exitprocs();
    if (p7_erroraddr) {
        char m[64];
        int k = sprintf(m, "Runtime error %03d at line %d.", code, line);
        p7_wrs(m, k, k, p7_out);
        p7_wln(p7_out);
    }
    p7_done();
    exit(p7_exitcode);
}

/* a virtual call with $R+: the object's link names a table (its
   instances' size, and the size negated) only if a constructor has set
   it */
void p7_vchk(const int *link, int line)
{
    if (!link || (unsigned)link % 4 || (unsigned)link >= 0x1000000 ||
        link[0] == 0 || link[0] + link[1] != 0)
        tpfail(210, line);
}

/* Turbo Pascal 5.5's generator, held to its own sequences: RandSeed :=
   RandSeed * 134775813 + 1; random(n) is the high 16 bits mod n, random
   the seed over 2^32 */
static unsigned nextseed(int *seed)
{
    unsigned s = (unsigned)*seed * 134775813u + 1u;
    *seed = (int)s;
    return s;
}

int p7_rand(int *seed, int n)
{
    unsigned s = nextseed(seed);
    return n == 0 ? 0 : (int)((s >> 16) % (unsigned)(n & 0xFFFF));
}

double p7_randr(int *seed)
{
    return nextseed(seed) / 4294967296.0;
}

void p7_randz(int *seed)
{
    *seed = (int)time(0);
}

double p7_int(double x)
{
    return x < 0 ? -floor(-x) : floor(x);
}

double p7_frac(double x)
{
    return x - p7_int(x);
}

/* upcase: libc370's toupper knows EBCDIC's three ranges of letters */
int p7_upc(int c)
{
    return toupper(c & 255);
}

typedef unsigned char tstr;

void p7_sasg(tstr *d, int max, const tstr *s)
{
    int n = s[0] < max ? s[0] : max;
    memmove(d + 1, s + 1, (size_t)n);
    d[0] = (tstr)n;
}

/* a char array of n as a Turbo string; -n: BP 7's zero-based array,
   up to a #0 */
void p7_sarr(tstr *d, const char *a, int n)
{
    if (n < 0) {
        int k = 0;
        n = -n;
        while (k < n && a[k])
            k++;
        n = k;
    }
    if (n > 255)
        n = 255;
    memmove(d + 1, a, (size_t)n);
    d[0] = (tstr)n;
}

void p7_scat(tstr *d, const tstr *a, const tstr *b)
{
    int na = a[0], nb = b[0];
    if (na + nb > 255)
        nb = 255 - na;
    memmove(d + 1 + na, b + 1, (size_t)nb);
    if (d != a)
        memmove(d + 1, a + 1, (size_t)na);
    d[0] = (tstr)(na + nb);
}

/* strings compare by their characters' codes: EBCDIC's order here */
int p7_tcmp(const tstr *a, const tstr *b)
{
    int i, n = a[0] < b[0] ? a[0] : b[0];
    for (i = 1; i <= n; i++)
        if (a[i] != b[i])
            return a[i] < b[i] ? -1 : 1;
    return a[0] - b[0];
}

int p7_ccmp(int c, const tstr *b)
{
    tstr a[2];
    a[0] = 1;
    a[1] = (tstr)c;
    return p7_tcmp(a, b);
}

void p7_copy(tstr *d, const tstr *s, int i, int n)
{
    if (i < 1)
        i = 1;
    if (i > s[0] || n < 0)
        n = 0;
    else if (n > s[0] - i + 1)
        n = s[0] - i + 1;
    memmove(d + 1, s + i, (size_t)n);
    d[0] = (tstr)n;
}

int p7_pos(const tstr *sub, const tstr *s)
{
    int i, n = sub[0];
    if (s[0] == 0)
        return 0;
    if (n == 0)
        return 1;           /* TP 5.5's answers, both */
    for (i = 1; i + n - 1 <= s[0]; i++)
        if (memcmp(s + i, sub + 1, (size_t)n) == 0)
            return i;
    return 0;
}

void p7_ins(const tstr *x, tstr *d, int max, int i)
{
    tstr t[512];
    int n = d[0], k;
    if (i < 1)
        i = 1;
    if (i > n + 1)
        i = n + 1;
    memcpy(t, d + 1, (size_t)(i - 1));
    memcpy(t + i - 1, x + 1, x[0]);
    memcpy(t + i - 1 + x[0], d + i, (size_t)(n - i + 1));
    k = n + x[0];
    if (k > max)
        k = max;
    memcpy(d + 1, t, (size_t)k);
    d[0] = (tstr)k;
}

void p7_del(tstr *d, int i, int n)
{
    int len = d[0];
    if (i < 1) {            /* TP 5.5 counts the run from i all the same */
        n += i - 1;
        i = 1;
    }
    if (i > len || n <= 0)
        return;
    if (n > len - i + 1)
        n = len - i + 1;
    memmove(d + i, d + i + n, (size_t)(len - i - n + 1));
    d[0] = (tstr)(len - n);
}

static void tostr(tstr *d, int max, const char *buf, int n, int w)
{
    tstr t[256];
    int pad = w > n ? w - n : 0, k;
    if (pad + n > 255)
        pad = 255 - n;
    memset(t + 1, ' ', (size_t)pad);
    memcpy(t + 1 + pad, buf, (size_t)n);
    k = pad + n;
    t[0] = (tstr)k;
    p7_sasg(d, max, t);
}

void p7_stri(int v, int w, tstr *d, int max)
{
    char buf[16];
    int n = sprintf(buf, "%d", v);
    tostr(d, max, buf, n, w);
}

/* The digits of x rounded to TP's 6-byte real, a 40-bit significand
   (round half to even, as the 8087 TP ran with does): dg[0].dg[1]..dg[40]
   times 10^e, the sign in *neg; 0 has all zeros.  On S/370 the double
   is hexadecimal floating point, so the fraction is rounded where its
   40th significant bit falls, and its digits come exactly from p7dtoa. */
static void tpdigits(double x, char *dg, int *e, int *neg, int round40)
{
    union { double d; unsigned w[2]; } u;
    unsigned hi, lo, f1, f0, half, mask, drop, lz;
    char digits[260];
    int nd, decpt, i;
    u.d = x;
    hi = u.w[0];
    lo = u.w[1];
    f1 = hi & 0xFFFFFFu;            /* the top 24 bits of 56 */
    f0 = lo;
    *neg = 0;
    for (i = 0; i <= 40; i++)
        dg[i] = '0';
    *e = 0;
    if (f1 == 0 && f0 == 0)
        return;
    for (lz = 0; lz < 4 && !(f1 & (0x800000u >> lz)); lz++)
        ;
    drop = 16 - lz;                 /* bits below the 40 kept, all in lo */
    half = 1u << (drop - 1);
    mask = (1u << drop) - 1;
    if (!round40)
        ;                           /* $N+: the double whole */
    else if ((f0 & mask) > half || ((f0 & mask) == half && (f0 & (half << 1)))) {
        f0 = (f0 & ~mask) + (mask + 1);
        if (f0 == 0)                /* the carry runs into the top */
            f1++;
    } else
        f0 &= ~mask;
    if (f1 & 0x1000000u) {          /* past 56 bits: a hex digit up */
        f0 = (f0 >> 4) | (f1 << 28);
        f1 = (f1 >> 4) & 0xFFFFFFu;
        hi += 0x01000000u;
    }
    nd = p7d_hfp_digits((hi & 0xFF000000u) | f1, f0, digits, &decpt, neg);
    if (nd > 41)
        nd = p7d_round_digits(digits, nd, 41, &decpt);
    for (i = 0; i < nd && i <= 40; i++)
        dg[i] = digits[i];
    *e = decpt - 1;
}

/* Turbo Pascal's real to text, held to TP 5.5's output.  The value is
   rounded once, half away from zero, at the digit asked for or at its
   11th significant digit, whichever comes first; a fixed form shows
   zeros past that.  With no fraction digits given, a field of w shows
   w - 7 of them in E form, from 1 to 10.  A fixed form shows at most 11. */
static int tpreal(double x, int w, int d, char *buf)
{
    char dg[48];
    char v[400];
    int e, neg, n = 0, i, k, p, r, hi, cnt, zero;
    int sig = n87 ? 18 : 11;
    tpdigits(x, dg, &e, &neg, !n87);
    zero = dg[0] == '0';
    if (zero)
        neg = 0;                    /* no negative zero */
    if (d < 0 || (n87 && !zero && e >= 36)) {
        /* E form; $N+ gives a fixed form of 10^36 or more this way too,
           all 18 digits */
        int nd = d < 0 ? w - (n87 ? 9 : 7) : sig - 1;
        if (nd < 1) nd = 1;
        if (nd > sig - 1) nd = sig - 1;
        if (dg[nd + 1] >= '5') {
            for (k = nd; k >= 0 && dg[k] == '9'; k--)
                dg[k] = '0';
            if (k < 0) {
                dg[0] = '1';
                e++;
            } else
                dg[k]++;
        }
        buf[n++] = neg ? '-' : ' ';
        buf[n++] = dg[0];
        buf[n++] = '.';
        for (i = 1; i <= nd; i++)
            buf[n++] = dg[i];
        n += sprintf(buf + n, n87 ? "E%c%04d" : "E%c%02d", e < 0 ? '-' : '+',
                     e < 0 ? -e : e);
        return n;
    }
    if (d > sig)
        d = sig;
    r = -d;
    if (!zero && e - (sig - 1) > r)
        r = e - (sig - 1);
    hi = (e > 0 ? e : 0) + 1;
    cnt = hi + d + 1;
    if (cnt > (int)sizeof v)
        cnt = sizeof v;
    for (k = 0; k < cnt; k++) {
        p = hi - k;
        v[k] = (!zero && p >= r && e - p >= 0 && e - p <= 40) ? dg[e - p] : '0';
    }
    p = r - 1;
    if (!zero && e - p >= 0 && e - p <= 40 && dg[e - p] >= '5') {
        for (k = hi - r; k >= 0 && v[k] == '9'; k--)
            v[k] = '0';
        if (k >= 0)
            v[k]++;
    }
    if (neg)
        buf[n++] = '-';
    for (k = 0; k < hi && v[k] == '0'; k++)
        ;
    for (; k <= hi; k++)
        buf[n++] = v[k];
    if (d > 0) {
        buf[n++] = '.';
        for (i = 1; i <= d; i++)
            buf[n++] = v[hi + i];
    }
    return n;
}

void p7_strr(double x, int w, int dg, tstr *d, int max)
{
    char buf[400];
    int n;
    if (dg == -2147483647)
        dg = -1;
    n = tpreal(x, w, dg, buf);
    tostr(d, max, buf, n, w);
}

/* val: a number in s, leading blanks allowed; *code is 0, or the
   position of the first character that is wrong (and the value 0) */
int p7_vali(const tstr *s, int *code)
{
    int i = 1, n = s[0], neg = 0, any = 0, hex = 0;
    unsigned v = 0;
    while (i <= n && s[i] == ' ')
        i++;
    if (i <= n && (s[i] == '+' || s[i] == '-'))
        neg = s[i++] == '-';
    if (i <= n && s[i] == '$') {
        hex = 1;
        i++;
    }
    for (; i <= n; i++) {
        int c = s[i], dgt;
        if (c >= '0' && c <= '9')
            dgt = c - '0';
        else if (hex && c >= 'a' && c <= 'f')
            dgt = c - 'a' + 10;
        else if (hex && c >= 'A' && c <= 'F')
            dgt = c - 'A' + 10;
        else
            break;
        {
            /* TP 5.5: decimal to 2147483647 whatever the sign (it
               refuses -2147483648, code 11); hex takes all 32 bits,
               $FFFFFFFF being -1 */
            unsigned long long nv =
                (unsigned long long)v * (hex ? 16u : 10u) + (unsigned)dgt;
            unsigned lim = hex ? 4294967295u : 2147483647u;
            if (nv > lim) {
                *code = i;
                return 0;
            }
            v = (unsigned)nv;
        }
        any = 1;
    }
    if (i <= n || !any) {
        *code = i;
        return 0;
    }
    *code = 0;
    return neg ? (int)(0u - v) : (int)v;
}

double p7_valr(const tstr *s, int *code)
{
    char dig[260];
    int i = 1, n = s[0], nd = 0, e10 = 0, neg = 0, digits = 0;
    unsigned hi, lo;
    while (i <= n && s[i] == ' ')
        i++;
    if (i <= n && (s[i] == '+' || s[i] == '-'))
        neg = s[i++] == '-';
    while (i <= n && s[i] >= '0' && s[i] <= '9') {
        if (nd || s[i] != '0')
            if (nd < 250) dig[nd++] = (char)(s[i] - '0'); else e10++;
        i++;
        digits = 1;
    }
    if (i <= n && s[i] == '.') {
        i++;
        while (i <= n && s[i] >= '0' && s[i] <= '9') {
            if (nd || s[i] != '0') {
                if (nd < 250) { dig[nd++] = (char)(s[i] - '0'); e10--; }
            } else
                e10--;
            i++;
            digits = 1;
        }
    }
    if (digits && i <= n && (s[i] == 'e' || s[i] == 'E')) {
        int j = i + 1, ed = 0, eneg = 0, ex = 0;
        if (j <= n && (s[j] == '+' || s[j] == '-'))
            eneg = s[j++] == '-';
        while (j <= n && s[j] >= '0' && s[j] <= '9') {
            if (ex < 100000) ex = ex * 10 + (s[j] - '0');
            j++;
            ed = 1;
        }
        if (!ed) {
            *code = j;
            return 0;
        }
        e10 += eneg ? -ex : ex;
        i = j;
    }
    if (i <= n || !digits) {
        *code = i;
        return 0;
    }
    if (p7d_hfp_from_digits(dig, nd, e10, neg, &hi, &lo)) {
        *code = i;      /* TP 5.5: past range, one past the end */
        return 0;
    }
    *code = 0;
    return p7d_hfp_make(hi, lo);
}

/* Turbo's write of a string, padded on the left to w */
void p7_wrt(const tstr *s, int w, p7file *f)
{
    p7_wrs((const char *)s + 1, s[0], w, f);
}

/* Turbo's read of a string: the characters up to the line end (not
   taken), at most max of them */
void p7_rdt(p7file *f, tstr *d, int max)
{
    int n = 0;
    while (n < max) {
        if (fill(f) || f->state == 2 || f->eoln)
            break;
        d[++n] = CH(f);
        f->state = 0;
    }
    d[0] = (tstr)n;
}


/* Turbo's ParamCount and ParamStr: the step's PARM, in libc370's words;
   ParamStr(0) the program */
int p7_pcnt(void)
{
    return p7_argc > 0 ? p7_argc - 1 : 0;
}

void p7_pstr(unsigned char *d, int n)
{
    const char *a = n >= 0 && n < p7_argc && p7_argv[n] ? p7_argv[n] : "";
    size_t k = strlen(a);
    if (k > 255)
        k = 255;
    memcpy(d + 1, a, k);
    d[0] = (unsigned char)k;
}

/* the end of a write statement, which Crt's cursor follows: there is no
   Crt on MVS's batch */
void p7_wend(void)
{
}

/* The Dos unit's run-time (units/dos.pas): its external routines are
   Pascal routines, called with their argument words below the stack
   pointer, so p7stub.asm's DOSGETDA and the rest hand them to these.
   A word parameter is two bytes: written as such, big-endian. */
void p7_dgdat(unsigned short *y, unsigned short *m, unsigned short *d,
              unsigned short *w) __asm__("P7DGDAT");
void p7_dgdat(unsigned short *y, unsigned short *m, unsigned short *d,
              unsigned short *w)
{
    time_t t = time(0);
    struct tm *tm = localtime(&t);
    *y = (unsigned short)(tm->tm_year + 1900);
    *m = (unsigned short)(tm->tm_mon + 1);
    *d = (unsigned short)tm->tm_mday;
    *w = (unsigned short)tm->tm_wday;
}

void p7_dgtim(unsigned short *h, unsigned short *m, unsigned short *s,
              unsigned short *c) __asm__("P7DGTIM");
void p7_dgtim(unsigned short *h, unsigned short *m, unsigned short *s,
              unsigned short *c)
{
    time_t t = time(0);
    struct tm *tm = localtime(&t);
    *h = (unsigned short)tm->tm_hour;
    *m = (unsigned short)tm->tm_min;
    *s = (unsigned short)tm->tm_sec;
    *c = 0;
}

static void cstr(unsigned char *d, const char *s)
{
    size_t k = s ? strlen(s) : 0;
    if (k > 255)
        k = 255;
    if (k)
        memcpy(d + 1, s, k);
    d[0] = (unsigned char)k;
}

/* MVS has no environment to count: its variables come one at a time
   from libc370's getenv (the SYSENV DD) */
int p7_denvc(void) __asm__("P7DENVC");
int p7_denvc(void)
{
    return 0;
}

void p7_denvs(int i, unsigned char *res) __asm__("P7DENVS");
void p7_denvs(int i, unsigned char *res)
{
    (void)i;
    cstr(res, "");
}

void p7_dgenv(const unsigned char *name, unsigned char *res) __asm__("P7DGENV");
void p7_dgenv(const unsigned char *name, unsigned char *res)
{
    char n[256];
    memcpy(n, name + 1, name[0]);
    n[name[0]] = 0;
    cstr(res, getenv(n));
}

void p7_err(int code, int line)
{
    static const char *const msg[] = {
        "error",
        "no case constant matches the selector",
        "mod by a divisor that is not positive",
        "division by zero",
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
        "dispose of storage not given by new, or disposed of already",
    };
    /* Turbo Pascal's numbers for the same errors (0: none of its own),
       held to TP 5.5 where it has them */
    static const short tpcode[] = {
        0, 0, 200, 200, 201, 201, 204, 204, 201, 203, 207, 207, 207,
        105, 104, 100, 2, 106, 106, 215, 207, 0, 0, 0, 2, 202, 205,
        204,
    };
    if (p7_out)
        lout(p7_out, 0);
    fflush(stdout);
    /* an error the run-time found itself: the line of the call into
       it, from the return point its STM left in CSAVE */
    if (line == 0 && p7_csave)
        line = ltfind((unsigned)p7_csave[12 / 4]);
    if (turbo && code > 0 && code < (int)(sizeof tpcode / sizeof tpcode[0])
        && tpcode[code]) {
        /* Turbo's message, on output, with the line for its address;
           the step's return code is Turbo's number */
        tpfail(tpcode[code], line);
    }
    fprintf(stderr, "pasc370: run-time error at line %d: %s%s%s\n", line,
            code >= 0 && code < (int)(sizeof msg / sizeof msg[0]) ? msg[code] : "error",
            p7_errname[0] ? ", " : "", p7_errname);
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
    /* a real too large for the machine, in compiled code (whose R13 is
       CSAVE): the error, at the line PASLINE has for where the program
       would have gone on (every operation is an RR one, of 2 bytes),
       with the registers as a call into C would have left them */
    if (code == 12 && p7_csave && (regs[13] & 0xFFFFFF) == (unsigned)p7_csave) {
        p7_csave[12 / 4] = (int)(inst + 2);
        p7_csave[56 / 4] = (int)regs[9];
        p7_csave[60 / 4] = (int)regs[10];
        p7_csave[68 / 4] = (int)regs[12];
        p7_err(26, 0);
    }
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

static void *heap_try(int n);

static void *heap_get(int n)
{
    void *p = heap_try(n);
    if (!p)
        p7_err(9, 0);
    return p;
}

/* HeapError, a Pascal function(size): 0 the error, 1 nil, 2 try again.
   Called from within a call into C that returns to Pascal afterwards,
   so the CSAVE words that call left (its registers, the parameter
   list) are kept and put back; the stack limit at 148 stays the
   run-time's own.  An integer result is its 16 bits */
static int callfn1(void *fn, int arg)
{
    int keep[36], r;
    memcpy(keep, p7_csave + 1, sizeof keep);
    r = p7callf(fn, p7_csave, arg);
    memcpy(p7_csave + 1, keep, sizeof keep);
    return (short)r;
}

static int heaperr(int n)
{
    return callfn1(p7_heaperror, n);
}

/* the heap as New and GetMem want it: HeapError asked when it is full */
static void *heap_user(int n)
{
    void *p;
    while (!(p = heap_try(n))) {
        int r = turbo && p7_heaperror ? heaperr(n) : 0;
        if (r == 1)
            return 0;
        if (r != 2)
            p7_err(9, 0);
    }
    return p;
}

static void *heap_try(int n)
{
    unsigned need = ((unsigned)(n > 0 ? n : 1) + 7 & ~7u) + 8;
    unsigned k = need / 8;
    unsigned *b, **pp;
    char *sp;
    if (k <= NCLASS && freel[k]) {
        b = freel[k];
        freel[k] = (unsigned *)b[1];
        b[1] = INUSE;
        return b + 2;
    }
    if (k > NCLASS)
        for (pp = &freel[0]; *pp; pp = (unsigned **)&(*pp)[1])
            if ((*pp)[0] == need) {
                b = *pp;
                *pp = (unsigned *)b[1];
                b[1] = INUSE;
                return b + 2;
            }
    /* the stack pointer of the Pascal routine calling: the R9 its call
       into C saved in CSAVE (STM 14,12,12(13)) */
    sp = (char *)p7_csave[56 / 4];
    /* once the program is ending with an error, its stack is done
       with: the message's line buffer may come from the heap even when
       the stack had met it (else the error would recur, in C) */
    if (heap_hp + need + GUARD > sp && !dying)
        return 0;
    b = (unsigned *)heap_hp;
    heap_hp += need;
    p7_csave[148 / 4] = (int)(heap_hp + GUARD);
    b[0] = need;
    b[1] = INUSE;
    return b + 2;
}

void *p7_new(int n)
{
    return heap_user(n);
}

/* new of a type with files in it: none of them open */
void *p7_newz(int n)
{
    void *p = heap_user(n);
    if (p)
        memset(p, 0, (size_t)n);
    return p;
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
    if (((unsigned *)p)[-1] != INUSE)
        p7_err(27, line);           /* a second time, most likely */
    /* the files in it closed first: the word before a block is its
       size and the header's */
    closerange(p, (char *)p + ((unsigned *)p)[-2] - 8);
    hfree(p);
}


/* Turbo's GetMem(p, n), FreeMem(p, n), Mark(p) and Release(p): p a
   pointer variable's address.  The heap grows up from heap_lo by one
   pointer, so a mark is that pointer, and Release takes it back there:
   every block given since is gone, and so are the free blocks above it */
void p7_getm(void **p, int n)
{
    *p = heap_user(n);
}

void p7_freem(void **p, int n)
{
    (void)n;
    p7_disp(*p, 0);
}

void p7_mark(void **p, int n)
{
    (void)n;
    *p = heap_hp;
}

void p7_rels(void **p, int n)
{
    char *m = (char *)*p;
    unsigned **pp;
    int k;
    (void)n;
    if (m < heap_lo || m > heap_hp)
        return;
    closerange(m, heap_hp);
    for (k = 0; k <= NCLASS; k++)
        for (pp = &freel[k]; *pp; )
            if ((char *)*pp >= m)
                *pp = (unsigned *)(*pp)[1];
            else
                pp = (unsigned **)&(*pp)[1];
    heap_hp = m;
    p7_csave[148 / 4] = (int)(heap_hp + GUARD);
}

/* MemAvail and MaxAvail: what lies between the heap's top and the
   stack, less the guard between them */
int p7_mavl(void)
{
    char *sp = (char *)p7_csave[56 / 4];
    long n = sp - heap_hp - GUARD;
    return n > 0 ? (int)n : 0;
}

/* Turbo's object assignment: n bytes, all but the target's link to its
   virtual-method table at off, which stays as it was */
void p7_ocopy(unsigned char *d, const unsigned char *s, int n, int off)
{
    memmove(d, s, (size_t)off);
    memmove(d + off + 4, s + off + 4, (size_t)(n - off - 4));
}

/* Include and Exclude (Borland Pascal 7): element v of set s */
/* Turbo: the elements outside lo..hi dropped; they are bytes' first and
   last */
void p7_smsk(unsigned char *s, int lo, int hi)
{
    memset(s, 0, (size_t)lo / 8);
    memset(s + hi / 8 + 1, 0, (size_t)(31 - hi / 8));
}

void p7_sadd(unsigned char *s, int v, int line)
{
    if (v < 0 || v > 255)
        p7_err(8, line);
    s[v >> 3] |= (unsigned char)(0x80 >> (v & 7));
}

void p7_sdel(unsigned char *s, int v, int line)
{
    if (v < 0 || v > 255)
        p7_err(8, line);
    s[v >> 3] &= (unsigned char)~(0x80 >> (v & 7));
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
static int tpreal(double x, int w, int d, char *buf);

void p7_wrr(double x, int w, int d, p7file *f)
{
    char buf[400], mant[260];
    int n, digits, e, neg, ae, k;
    if (turbo) {
        if (d == -2147483647)
            d = -1;
        n = tpreal(x, w, d, buf);
        if (wfile(f, 0))
        return;
        pad(w - n, f);
        outn(buf, n, f);
        return;
    }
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
    if (wfile(f, 0))
        return;
    pad(w - n, f);
    outn(buf, n, f);
}

int p7_round(double x)
{
    double r = x < 0 ? -floor(-x + 0.5) : floor(x + 0.5);
    /* -2147483648 is a representable int */
    if (!(r >= -2147483648.0 && r <= 2147483647.0))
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

/* e to the 174.673 is the last this machine holds */
double p7_exp(double x)
{
    if (x > 174.67308)
        p7_err(26, 0);
    return exp(x);
}

int p7_trunc(double x)
{
    /* trunc(-2147483648.9) is -2147483648 */
    if (!(x < 2147483648.0 && x > -2147483649.0))
        p7_err(20, 0);
    return (int)x;
}

/* ---------------------------------------------------------------- files */

/* ------------------------------------------- Turbo's names for files

   assign(f, name) names a data set: unquoted, upper-cased and given the
   job's user id in front, as TSO gives its prefix ('OUT.TXT' is
   HERC01.OUT.TXT); quoted, as it stands; 'DD:name', the DD; '', the
   console.  The names live here, by file, not in the file variable. */
static struct { p7file *f; char *name; } tnames[256];

static void tunrange(const char *lo, const char *hi)
{
    int k;
    for (k = 0; k < 256; k++)
        if (tnames[k].f && (const char *)tnames[k].f >= lo &&
            (const char *)tnames[k].f < hi)
            tunname(tnames[k].f);
}

static char *tname(p7file *f)
{
    int k;
    for (k = 0; k < 256; k++)
        if (tnames[k].f == f)
            return tnames[k].name;
    return 0;
}

static void tunname(p7file *f)
{
    int k;
    for (k = 0; k < 256; k++)
        if (tnames[k].f == f) {
            hfree(tnames[k].name);
            tnames[k].f = 0;
            tnames[k].name = 0;
        }
}

/* the user id the job runs under (its ACEE), for a name's prefix; "" */
static const char *userid(void)
{
    static char id[9];
    ACEE *a;
    int k;
    if (!id[0]) {
        a = racf_get_acee();
        if (a && a->aceeusrl > 0) {
            for (k = 0; k < 8 && k < a->aceeusrl && a->aceeusri[k] != ' '; k++)
                id[k] = a->aceeusri[k];
            id[k] = 0;
        }
    }
    return id;
}

/* the data set name (fully qualified, no quotes) or "dd:NAME" of
   Turbo's name s, into out (60 bytes); 0, or 1 when s is the console */
static int mvsname(const char *s, char *out)
{
    int n = 0, k;
    while (*s == ' ')
        s++;
    k = (int)strlen(s);
    while (k > 0 && s[k - 1] == ' ')
        k--;
    if (k == 0)
        return 1;
    /* DOS's devices: CON the console; PRN and LPT1-3 the printer, a
       SYSOUT data set (libc370's '*') */
    if (k <= 4) {
        char d[5];
        for (n = 0; n < k; n++)
            d[n] = (char)toupper((unsigned char)s[n]);
        d[k] = 0;
        if (strcmp(d, "CON") == 0)
            return 1;
        if (strcmp(d, "NUL") == 0)
            return 3;
        if (strcmp(d, "PRN") == 0 || strcmp(d, "LPT1") == 0 ||
            strcmp(d, "LPT2") == 0 || strcmp(d, "LPT3") == 0) {
            strcpy(out, "*");
            return 0;
        }
        n = 0;
    }
    if (k > 3 && toupper((unsigned char)s[0]) == 'D' &&
        toupper((unsigned char)s[1]) == 'D' && s[2] == ':') {
        memcpy(out, "dd:", 3);
        for (n = 3, s += 3, k -= 3; k > 0 && n < 11; k--)
            out[n++] = (char)toupper((unsigned char)*s++);
    } else if (s[0] == '\'') {
        for (s++, k--; k > 0 && *s != '\'' && n < 56; k--)
            out[n++] = (char)toupper((unsigned char)*s++);
    } else {
        const char *u = userid();
        /* a DOS path: its drive letter dropped, its directories the
           data set name's qualifiers (DATA\X.DAT is DATA.X.DAT) */
        if (k > 2 && isalpha((unsigned char)s[0]) && s[1] == ':') {
            s += 2;
            k -= 2;
        }
        while (k > 0 && (*s == '\\' || *s == '/')) {
            s++;
            k--;
        }
        if (*u) {
            n = (int)strlen(u);
            memcpy(out, u, (size_t)n);
            out[n++] = '.';
        }
        for (; k > 0 && n < 56; k--, s++)
            out[n++] = *s == '\\' || *s == '/' ? '.'
                       : (char)toupper((unsigned char)*s);
    }
    out[n] = 0;
    return 0;
}

/* assign(f, name): name a Turbo string */
void p7_asgn(p7file *f, const tstr *s)
{
    int k;
    tunname(f);
    for (k = 0; k < 256 && tnames[k].f; k++)
        ;
    if (k == 256)
        p7_err(16, 0);
    tnames[k].name = heap_get(s[0] + 1);
    memcpy(tnames[k].name, s + 1, s[0]);
    tnames[k].name[s[0]] = 0;
    tnames[k].f = f;
    if (turbo)
        tpassign(f, tnames[k].name);
}

/* the name to open file f by, into name (64 bytes): a data set's,
   quoted, or dd:NAME, or '*' (a SYSOUT data set); 0, or 1 the console,
   3 NUL */
static int openname(p7file *f, char *name)
{
    const char *tn = turbo ? tname(f) : 0;
    int i;
    if (tn) {
        i = mvsname(tn, name);
        if (i)
            return i;
        if (strncmp(name, "dd:", 3) != 0 && strcmp(name, "*") != 0) {
            /* a data set by its name: quoted, so that no prefix is put
               on it again */
            memmove(name + 1, name, strlen(name) + 1);
            name[0] = '\'';
            strcat(name, "'");
        }
        return 0;
    }
    strcpy(name, "dd:");
    for (i = 0; i < 8 && f->dd[i] != ' '; i++)
        name[3 + i] = f->dd[i];
    name[3 + i] = 0;
    return 0;
}

/* A library read as a text file: a DD naming a partitioned data set
   and no member gives its members, each after a mark line of chr(28)
   and the member's name -- p7's unit library (its ulib), so that a
   Turbo program's units are found by name in a PDS on //ULIB.  The
   directory is read as QSAM reads one, 256-byte blocks, and taken for
   one only if it parses: each block's used count, its entries' names,
   the X'FF' name that ends it.  1 if f now holds the members */
static int pdsstream(p7file *f, const char *dd)
{
    char mode[64], names[1000][9], mem[80], line[300];
    unsigned char b[256];
    int n = 0, end = 0, k;
    FILE *d;
    sprintf(mode, "rb,recfm=f,lrecl=256,blksize=256");
    d = fopen(dd, mode);
    if (!d)
        return 0;
    while (!end && fread(b, 1, 256, d) == 256) {
        int used = b[0] << 8 | b[1], p = 2;
        if (used < 2 || used > 256)
            break;
        while (p + 12 <= used) {
            if (b[p] == 0xFF) {
                end = 1;
                break;
            }
            for (k = 0; k < 8; k++) {
                int c = b[p + k];
                if (!(isupper(c) || isdigit(c) || c == '@' || c == '#' ||
                      c == '$' || (c == ' ' && k > 0)))
                    break;
            }
            if (k < 8 || n == 1000)
                break;
            memcpy(names[n], b + p, 8);
            for (k = 8; k > 0 && names[n][k - 1] == ' '; k--)
                ;
            names[n][k] = 0;
            n++;
            p += 12 + 2 * (b[p + 11] & 0x1F);
        }
        if (!end && p + 12 <= used)
            break;                  /* not a directory's entries */
    }
    fclose(d);
    if (!end)
        return 0;
    f->mem = 1;
    f->mlen = f->mpos = 0;
    if (f->mcap < 0)
        f->mcap = 0;
    for (k = 0; k < n; k++) {
        FILE *m;
        sprintf(mem, "%s(%s)", dd, names[k]);
        m = fopen(mem, "r");
        if (!m)
            continue;
        line[0] = 28;
        strcpy(line + 1, names[k]);
        strcat(line, "\n");
        memput(f, line, (int)strlen(line));
        while (fgets(line, sizeof line, m))
            memput(f, line, (int)strlen(line));
        fclose(m);
    }
    return 1;
}

/* writing: 0 reset, 1 rewrite, 2 append (Turbo's).  A Turbo typed or
   untyped file is opened for both reading and writing, mode 3 */
static void openf(p7file *f, int size, int text, int writing)
{
    char name[64], mode[64];
    const char *tn = turbo ? tname(f) : 0;
    int i, both = turbo && !text;
    if (PENDING)
        return;
    /* a text file a program's device driver serves */
    if (turbo && text && drvopen(f, writing))
        return;
    /* Input and Output as the program got them; once assign, or E+'s
       reset(input, name), has named one, it opens as any file does: TP
       5.5 reads the named file, and says 2 for a missing one */
    if ((f == p7_in || f == p7_out) && !tn &&
        !(stdnamed & (f == p7_in ? 1 : 2))) {
        if (f->mode != (writing ? 2 : 1))
            ioerr(writing ? 13 : 14, writing ? 105 : 104, 0);
        return;
    }
    if (tn || (f->dd[0] && f->dd[0] != ' ')) {
        lout(f, 0);
        if (f->fp && f->fp != stdin && f->fp != stdout)
            fclose(f->fp);
        f->fp = 0;
        /* what it was before (NUL, in storage) it is not now */
        f->mem = 0;
        if (f->mcap < 0)
            f->mcap = 0;
        i = openname(f, name);
        if (i == 1) {
            /* Turbo's assign(f, ''), or CON: the console */
            f->fp = writing ? stdout : stdin;
            goto opened;
        }
        if (i == 3) {
            /* NUL: nothing to read, and what is written goes nowhere */
            f->mem = 1;
            f->mlen = f->mpos = 0;
            if (f->mbuf)
                hfree(f->mbuf);
            f->mbuf = 0;
            f->mcap = -1;
            goto opened;
        }
        if (!writing && text && strncmp(name, "dd:", 3) == 0 &&
            !strchr(name, '(') && pdsstream(f, name))
            goto opened;            /* a library: its members */
        if (writing == 2 && name[0] == '\'') {
            /* Append wants a file that is there; "a" would make one */
            f->fp = fopen(name, "r");
            if (!f->fp) {
                f->mode = 0;
                ioerr(16, 2, 0);
                return;
            }
            fclose(f->fp);
        }
        if (both && !writing)       /* FileMode 0: reset reads only */
            f->fp = fopen(name, p7_filemode == 0 ? "rb" : "r+b");
        else if (writing == 1 && !text && size > 0 && size <= 32760) {
            /* a file of records: one element a record, FB of its size,
               whatever the DD says, so that other programs (COBOL, a
               utility) read what Pascal wrote record for record */
            int blk = size >= 6144 ? size : 6144 / size * size;
            sprintf(mode, "%s,recfm=fb,lrecl=%d,blksize=%d",
                    both ? "w+b" : "wb", size, blk);
            f->fp = fopen(name, mode);
        } else
            f->fp = fopen(name, writing == 2 ? (text ? "a" : "ab")
                                : writing ? (text ? "w" : "wb")
                                : (text ? "r" : "rb"));
        if (!f->fp) {
            f->mode = 0;
            /* which DD statement, for ISO's message (Turbo's is TP's
               number, and a failed open under $I- is no error) */
            if (!turbo && strncmp(name, "dd:", 3) == 0)
                sprintf(p7_errname, "DD %.8s", name + 3);
            ioerr(16, 2, 0);
            return;
        }
    } else if (turbo) {
        ioerr(24, 102, 0);          /* Turbo: never assigned */
        return;
    } else {
        if (!writing && !f->mem)
            p7_err(24, 0);
        if (f->mcap < 0)
            f->mcap = 0;
        f->mem = 1;
        if (writing)
            f->mlen = 0;
        f->mpos = 0;
    }
opened:
    forget(f);
    if (nopen < 256)
        open_files[nopen++] = f;
    f->mode = both ? 3 : writing ? 2 : 1;
    f->state = 0;
    f->text = text;
    f->size = size;
    f->eoln = 0;
    f->col = 0;
    f->last = both && !writing && p7_filemode == 0 ? 2 : !writing;
    tpopened(f, writing);
}

/* ------------------------------------------------------ Turbo's files */

int p7_iores(void)
{
    int r = inoutres;
    inoutres = 0;
    return r;
}

/* $I+: an I/O error ends the program, in TP's words and with its code */
void p7_iochk(int line)
{
    if (inoutres) {
        int r = inoutres;
        inoutres = 0;
        tpfail(r, line);
    }
}


/* ChDir, MkDir, RmDir: MVS has no directories (IOResult 3, no such
   path; 5, refused); GetDir gives the user's prefix, the nearest thing
   to a current directory that names data sets */
void p7_chdir(const tstr *s, int line)
{
    if (s[0] == 0)              /* TP: ChDir('') does nothing */
        return;
    if (!PENDING)
        ioerr(16, 3, line);
}

void p7_mkdir(const tstr *s, int line)
{
    (void)s;
    if (!PENDING)
        ioerr(16, 5, line);
}

void p7_rmdir(const tstr *s, int line)
{
    (void)s;
    if (!PENDING)
        ioerr(16, 5, line);
}

void p7_gdir(int drive, tstr *s, int max)
{
    const char *u = userid();
    (void)drive;
    tostr(s, max, u, (int)strlen(u), 0);
}


/* The Dos unit's file routines, on data sets: FindFirst and FindNext
   search the catalog, a pattern like 'X*.DAT' standing for the data
   sets HERC01.X*.DAT (the user's prefix, as assign has it; a quoted
   pattern as it stands).  Every data set is an archive file ($20); its
   time is its creation date; its size is not kept (0).  A SearchRec is
   21 bytes of fill (here the search, a word, and the next entry's
   place, a word), the attribute byte, the time and size, the name. */
#define NSRCH 8
static DSLIST **srch[NSRCH];

/* into SearchRec s, the entry at k of search h, or the search's end */
static int srnext(unsigned char *s, int h)
{
    int k;
    DSLIST *d;
    const char *u, *n;
    size_t len;
    memcpy(&k, s + 4, 4);
    if (h < 0 || h >= NSRCH || !srch[h] || !srch[h][k]) {
        if (h >= 0 && h < NSRCH && srch[h]) {
            __freeds(&srch[h]);
            srch[h] = 0;
        }
        return 18;
    }
    d = srch[h][k];
    k++;
    memcpy(s + 4, &k, 4);
    s[21] = 0x20;
    {
        int t = d->cryear >= 1980 ? (d->cryear - 1980) << 25 |
                d->crmon << 21 | d->crday << 16 : 0;
        memcpy(s + 22, &t, 4);
    }
    memset(s + 26, 0, 4);
    /* the name, without the user's prefix */
    n = d->dsn;
    u = userid();
    len = strlen(u);
    if (len && strncmp(n, u, len) == 0 && n[len] == '.')
        n += len + 1;
    len = strlen(n);
    while (len > 0 && n[len - 1] == ' ')
        len--;
    if (len > 12)
        len = 12;
    s[30] = (unsigned char)len;
    memcpy(s + 31, n, len);
    return 0;
}

int p7_dfind1(const tstr *path, int attr, unsigned char *s) __asm__("P7DFIND1");
int p7_dfind1(const tstr *path, int attr, unsigned char *s)
{
    char t[256], name[64], level[64];
    int h, k = 0;
    char *dot;
    (void)attr;
    memcpy(t, path + 1, path[0]);
    t[path[0]] = 0;
    if (mvsname(t, name) || strncmp(name, "dd:", 3) == 0)
        return 3;
    for (h = 0; h < NSRCH && srch[h]; h++)
        ;
    if (h == NSRCH)
        return 4;                   /* too many searches at once */
    strcpy(level, name);
    dot = strchr(level, '.');
    if (dot)
        *dot = 0;
    srch[h] = __listds(level, "NONVSAM VOLUME", name);
    if (!srch[h])
        return 18;
    memcpy(s, &h, 4);
    memcpy(s + 4, &k, 4);
    return srnext(s, h);
}

int p7_dfind2(unsigned char *s) __asm__("P7DFIND2");
int p7_dfind2(unsigned char *s)
{
    int h;
    memcpy(&h, s, 4);
    return srnext(s, h);
}

/* the data set file f is assigned to can be opened: 1 */
static int dsexists(const char *name)
{
    char q[64];
    FILE *fp;
    if (strncmp(name, "dd:", 3) == 0)
        fp = fopen(name, "r");
    else {
        sprintf(q, "'%s'", name);
        fp = fopen(q, "r");
    }
    if (!fp)
        return 0;
    fclose(fp);
    return 1;
}

int p7_dgfatr(p7file *f, unsigned short *a) __asm__("P7DGFATR");
int p7_dgfatr(p7file *f, unsigned short *a)
{
    char name[64];
    const char *tn;
    f = (p7file *)((unsigned char *)f + TPREC);   /* past TP's record */
    tn = tname(f);
    if (!tn || mvsname(tn, name) || !dsexists(name))
        return 2;
    *a = 0x20;
    return 0;
}

/* a data set has no attributes to set */
int p7_dsfatr(p7file *f, int attr) __asm__("P7DSFATR");
int p7_dsfatr(p7file *f, int attr)
{
    char name[64];
    const char *tn;
    f = (p7file *)((unsigned char *)f + TPREC);   /* past TP's record */
    tn = tname(f);
    (void)attr;
    if (!tn || mvsname(tn, name) || !dsexists(name))
        return 2;
    return 0;
}

int p7_dgftim(p7file *f, int *t) __asm__("P7DGFTIM");
int p7_dgftim(p7file *f, int *t)
{
    char name[64], level[64], *dot;
    const char *tn;
    f = (p7file *)((unsigned char *)f + TPREC);   /* past TP's record */
    tn = tname(f);
    DSLIST **l;
    if (!tn || mvsname(tn, name) || strncmp(name, "dd:", 3) == 0)
        return 6;
    strcpy(level, name);
    dot = strchr(level, '.');
    if (dot)
        *dot = 0;
    l = __listds(level, "NONVSAM VOLUME", name);
    if (!l || !l[0]) {
        if (l)
            __freeds(&l);
        return 6;
    }
    *t = l[0]->cryear >= 1980 ? (l[0]->cryear - 1980) << 25 |
         l[0]->crmon << 21 | l[0]->crday << 16 : 0;
    __freeds(&l);
    return 0;
}

int p7_dexist(const tstr *path) __asm__("P7DEXIST");
int p7_dexist(const tstr *path)
{
    char t[256], name[64];
    memcpy(t, path + 1, path[0]);
    t[path[0]] = 0;
    return !mvsname(t, name) && dsexists(name);
}

/* FExpand: the data set's whole name */
void p7_dfexp(const tstr *path, tstr *res) __asm__("P7DFEXP");
void p7_dfexp(const tstr *path, tstr *res)
{
    char t[256], name[64];
    memcpy(t, path + 1, path[0]);
    t[path[0]] = 0;
    if (mvsname(t, name))
        name[0] = 0;
    tostr(res, 79, name, (int)strlen(name), 0);
}

void p7_apnd(p7file *f)
{
    openf(f, 1, 1, 2);
}

void p7_close(p7file *f)
{
    if (PENDING)
        return;
    if (f->mode == 0) {
        ioerr(0, 103, 0);
        return;
    }
    if (tpdrv(f)) {
        drvclose(f);
        return;
    }
    if (turbo)
        tpsetw(f, TP_MODE, fmClosed);
    lout(f, 0);
    if (f->fp && f->fp != stdin && f->fp != stdout)
        fclose(f->fp);
    else if (f->fp)
        fflush(f->fp);
    f->fp = 0;
    f->mode = 0;
    forget(f);
}

/* ------------------------------------------ Turbo's file records (S5) */

/* the run-time's own OpenFunc, InOutFunc, FlushFunc and CloseFunc, as
   Assign puts them: a mark, never called */
static char tpnative;

/* Assign: the record as TP's Assign leaves it */
static void tpassign(p7file *f, const char *name)
{
    unsigned char *r = tprec(f);
    size_t k = strlen(name);
    memset(r, 0, TPREC);
    tpsetw(f, TP_MODE, fmClosed);
    tpsetw(f, TP_SIZE, 128);
    tpsetp(f, TP_BPTR, r + TP_BUF);
    tpsetp(f, TP_OPEN, &tpnative);
    tpsetp(f, TP_INOUT, &tpnative);
    tpsetp(f, TP_FLUSH, &tpnative);
    tpsetp(f, TP_CLOSE, &tpnative);
    if (k > 79)
        k = 79;
    memcpy(r + TP_NAME, name, k);
}

/* input and output: assigned to the console, open */
static void tpstd(p7file *f, unsigned mode)
{
    if (!f)
        return;
    tpassign(f, "");
    tpsetw(f, TP_MODE, mode);
    tpsetw(f, TP_HANDLE, mode == fmInput ? 0 : 1);
}

/* a text file a program's device driver serves */
static int tpdrv(p7file *f)
{
    return turbo && tpw(f, TP_PRIV) == 1;
}

/* one of a driver's functions, of the record: its result, an I/O
   error if not 0 */
static int drvcall(p7file *f, int o)
{
    void *fn = tpp(f, o);
    int r;
    if (!fn || fn == &tpnative)
        return 0;
    r = callfn1(fn, (int)tprec(f));
    if (r)
        ioerr(0, r, 0);
    return r;
}

/* Reset, Rewrite, Append of a text file whose OpenFunc is a program's:
   1 if so (done) */
static int drvopen(p7file *f, int writing)
{
    void *fn = tpp(f, TP_OPEN);
    if (!fn || fn == &tpnative)
        return 0;
    forget(f);
    if (nopen < 256)
        open_files[nopen++] = f;
    tpsetw(f, TP_PRIV, 1);
    tpsetw(f, TP_MODE, writing == 0 ? fmInput : writing == 1 ? fmOutput
                                                             : fmInOut);
    tpsetw(f, TP_BPOS, 0);
    tpsetw(f, TP_BEND, 0);
    f->fp = 0;
    f->mem = 0;
    f->mode = writing ? 2 : 1;
    f->state = 0;
    f->text = 1;
    f->size = 1;
    f->eoln = 0;
    f->col = 0;
    f->last = !writing;
    drvcall(f, TP_OPEN);
    if (tpw(f, TP_MODE) == fmInOut)     /* Append: output from here */
        tpsetw(f, TP_MODE, fmOutput);
    return 1;
}

/* a driver's next character, EOF at its end */
static int drvget(p7file *f)
{
    unsigned char *b;
    unsigned pos;
    if (tpw(f, TP_BPOS) >= tpw(f, TP_BEND)) {
        tpsetw(f, TP_BPOS, 0);
        tpsetw(f, TP_BEND, 0);
        drvcall(f, TP_INOUT);
        if (tpw(f, TP_BPOS) >= tpw(f, TP_BEND))
            return EOF;
    }
    b = tpp(f, TP_BPTR);
    pos = tpw(f, TP_BPOS);
    tpsetw(f, TP_BPOS, pos + 1);
    return b[pos] == 26 ? EOF : b[pos];   /* ^Z, the end, as TP has it */
}

static void drvput(p7file *f, int c)
{
    unsigned char *b = tpp(f, TP_BPTR);
    unsigned pos = tpw(f, TP_BPOS);
    b[pos] = (unsigned char)c;
    tpsetw(f, TP_BPOS, pos + 1);
    if (pos + 1 >= tpw(f, TP_SIZE))
        drvcall(f, TP_INOUT);
}

/* Close of a driver's file: the buffer written, then CloseFunc */
static void drvclose(p7file *f)
{
    if (tpw(f, TP_MODE) == fmOutput && tpw(f, TP_BPOS) > 0)
        drvcall(f, TP_INOUT);
    drvcall(f, TP_CLOSE);
    tpsetw(f, TP_MODE, fmClosed);
    tpsetw(f, TP_PRIV, 0);
    f->mode = 0;
    forget(f);
}

/* the end of a Read, Readln, Write or Writeln of a text file */
void p7_tend(p7file *f)
{
    if (tpdrv(f) && f->mode != 0)
        drvcall(f, TP_FLUSH);
}

/* an open file's record after the run-time's own open; its Handle a
   DOS-like number, 5 up, as there is no file descriptor */
static void tpopened(p7file *f, int writing)
{
    if (!turbo)
        return;
    tpsetw(f, TP_PRIV, 0);
    tpsetw(f, TP_MODE, !f->text ? fmInOut : writing ? fmOutput : fmInput);
    tpsetw(f, TP_HANDLE, f->fp == stdin ? 0 : f->fp == stdout ? 1
                                                : 4 + (unsigned)nopen);
    if (!f->text)
        tpsetw(f, TP_SIZE, (unsigned)f->size);
}

/* a program may write Mode and RecSize itself, TP's way of reading a
   text file as an untyped one for a while: the run-time follows.  The
   file's place is past the line read (TP's, past its buffer) */
static void tpfollow(p7file *f)
{
    unsigned m;
    if (!turbo || !f->text || f->mode == 0 || tpdrv(f) || f->mem)
        return;
    m = tpw(f, TP_MODE);
    if (m == fmInOut && f->mode != 3) {
        lout(f, 0);
        f->mode = 3;
        f->size = tpw(f, TP_SIZE) ? (int)tpw(f, TP_SIZE) : 1;
    } else if (m == fmInput && f->mode == 3) {
        f->mode = 1;
        f->size = 1;
        f->state = 0;
        f->last = 1;
    } else if (m == fmOutput && f->mode == 3) {
        f->mode = 2;
        f->size = 1;
    } else if (f->mode == 3)
        f->size = tpw(f, TP_SIZE) ? (int)tpw(f, TP_SIZE) : 1;
}

/* the data set f is assigned, fully qualified, into name; 0 or 1 */
static int dsnof(p7file *f, char *name)
{
    const char *tn = tname(f);
    if (!tn || mvsname(tn, name) || strncmp(name, "dd:", 3) == 0)
        return 0;
    return 1;
}

void p7_erase(p7file *f)
{
    char name[64];
    if (PENDING)
        return;
    if (!tname(f))
        ioerr(0, 102, 0);
    else if (!dsnof(f, name))
        ioerr(0, 2, 0);
    else if (remove(name) != 0)
        ioerr(0, dsexists(name) ? 5 : 2, 0);
}

void p7_ren(p7file *f, const tstr *s)
{
    char from[64], to[64], t[256];
    if (PENDING)
        return;
    if (!tname(f)) {
        ioerr(0, 102, 0);
        return;
    }
    memcpy(t, s + 1, s[0]);
    t[s[0]] = 0;
    if (!dsnof(f, from) || mvsname(t, to) || strncmp(to, "dd:", 3) == 0 ||
        !dsexists(from)) {
        ioerr(0, 2, 0);
        return;
    }
    /* DOS does not rename onto a file that is there */
    if (dsexists(to) || rename(from, to) != 0) {
        ioerr(0, 5, 0);
        return;
    }
    p7_asgn(f, s);
}

void p7_flush(p7file *f)
{
    if (PENDING)
        return;
    if (f->mode == 0)
        ioerr(0, 103, 0);
    else if (f->mode != 1) {        /* one being read: nothing to do */
        lout(f, 0);
        if (f->fp)
            fflush(f->fp);
    }
}

/* Truncate: a sequential data set cannot be cut short in place, so
   what lies before the file's place is read, the data set written again
   with it, and opened for update again there */
void p7_trnc(p7file *f)
{
    char name[64], *b;
    long pos;
    if (rafile(f) || readonly(f))
        return;
    pos = ftell(f->fp);
    if (openname(f, name) != 0 || pos < 0) {
        ioerr(0, 5, 0);
        return;
    }
    b = heap_get(pos > 0 ? (int)pos : 1);
    rewind(f->fp);
    if ((long)fread(b, 1, (size_t)pos, f->fp) != pos) {
        hfree(b);
        ioerr(0, 100, 0);
        return;
    }
    fclose(f->fp);
    f->fp = fopen(name, "wb");
    if (f->fp && pos > 0)
        fwrite(b, 1, (size_t)pos, f->fp);
    if (f->fp)
        fclose(f->fp);
    f->fp = fopen(name, "r+b");
    hfree(b);
    if (!f->fp) {
        f->mode = 0;
        ioerr(0, 5, 0);
        return;
    }
    fseek(f->fp, pos, SEEK_SET);
}

/* the open random-access (typed or untyped) file f, or the error */
static int rafile(p7file *f)
{
    if (PENDING)
        return 1;
    tpfollow(f);
    if (f->mode != 3)
        return ioerr(0, 103, 0);
    return 0;
}

/* 1, and the error, if f was opened to read only */
static int readonly(p7file *f)
{
    return f->last == 2 && ioerr(0, 5, 0);
}

static long tfsize(p7file *f)
{
    long here = ftell(f->fp), end;
    fseek(f->fp, 0, SEEK_END);
    end = ftell(f->fp);
    fseek(f->fp, here, SEEK_SET);
    return end;
}

int p7_fsize(p7file *f)
{
    return rafile(f) ? 0 : (int)(tfsize(f) / f->size);
}

int p7_fpos(p7file *f)
{
    return rafile(f) ? 0 : (int)(ftell(f->fp) / f->size);
}

void p7_seek(p7file *f, int n)
{
    if (rafile(f))
        return;
    if (n < 0)          /* past the end is no error, as in TP 5.5 */
        ioerr(0, 1, 0);
    else
        fseek(f->fp, (long)n * f->size, SEEK_SET);
}

/* read(f, v) and write(f, v) of a typed file: one record at v */
void p7_trd(p7file *f, void *v)
{
    if (rafile(f))
        return;
    fseek(f->fp, 0, SEEK_CUR);
    if (fread(v, 1, (size_t)f->size, f->fp) != (size_t)f->size)
        ioerr(0, 100, 0);
}

void p7_twr(p7file *f, const void *v)
{
    if (rafile(f) || readonly(f))
        return;
    fseek(f->fp, 0, SEEK_CUR);
    if (fwrite(v, 1, (size_t)f->size, f->fp) != (size_t)f->size)
        ioerr(0, 101, 0);
}

/* blockread/blockwrite of n records at v; *got takes how many were, or
   when got is 0 fewer is an error */
void p7_blkrd(p7file *f, void *v, int n, int *got)
{
    size_t k;
    if (rafile(f)) {
        if (got)
            *got = 0;
        return;
    }
    fseek(f->fp, 0, SEEK_CUR);
    k = fread(v, (size_t)f->size, (size_t)n, f->fp);
    if (got)
        *got = (int)k;
    else if (k != (size_t)n)
        ioerr(0, 100, 0);
}

void p7_blkwr(p7file *f, const void *v, int n, int *got)
{
    size_t k;
    if (rafile(f) || readonly(f)) {
        if (got)
            *got = 0;
        return;
    }
    fseek(f->fp, 0, SEEK_CUR);
    k = fwrite(v, (size_t)f->size, (size_t)n, f->fp);
    if (got)
        *got = (int)k;
    else if (k != (size_t)n)
        ioerr(0, 101, 0);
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
    if (tpdrv(f)) {
        /* a driver's characters, to TP's line end: a CR (an LF after
           it passed over) or an LF; its blanks are its own */
        c = drvget(f);
        if (c == EOF)
            return 0;
        while (c != EOF && c != 13 && c != 10 && c != '\n') {
            lroom(f, n + 1);
            f->lbuf[n++] = (char)c;
            c = drvget(f);
        }
        f->mlen = c == EOF ? 2 : 0;
        if (c == 13) {
            c = drvget(f);
            if (c != 10) {
                f->mlen = 1;
                if (c != EOF)
                    tpsetw(f, TP_BPOS, tpw(f, TP_BPOS) - 1);
            }
        }
        f->llen = n;
        f->lpos = 0;
        return 1;
    }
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
/* fill f^ if it is not: 0, or 1 after an error (Turbo's, pending) */
static int fill(p7file *f)
{
    if (PENDING)
        return 1;
    tpfollow(f);
    if (f->mode != 1)
        return ioerr(14, 104, 0);
    if (f->state != 0)
        return 0;
    if (!f->text) {
        if (fread_(f->buf, f->size, f))
            f->state = 1;
        else
            f->state = 2;
        return 0;
    }
    if (f->last) {
        if (!nextline(f)) {
            f->state = 2;
            return 0;
        }
        f->last = 0;
    }
    f->buf[0] = f->buf[1] = f->buf[2] = 0;
    if (f->lpos < f->llen) {
        CH(f) = (unsigned char)f->lbuf[f->lpos++];
        f->eoln = 0;
        if (turbo && CH(f) == 26) {     /* Turbo: a ^Z ends the text */
            f->state = 2;
            return 0;
        }
    } else if (tpdrv(f) && f->mlen == 2) {
        f->state = 2;                   /* no line end: Turbo adds none */
        return 0;
    } else {
        CH(f) = ' ';
        f->eoln = tpdrv(f) && f->mlen == 1 ? 2 : 1;
        f->last = 1;
    }
    f->state = 1;
    return 0;
}

/* BP 7's read of a PChar or a zero-based char array: the characters up
   to the line end (not taken) into p, at most max, a #0 after */
void p7_rdpc(char *p, int max, p7file *f)
{
    int n = 0;
    while (n < max) {
        if (fill(f) || f->state == 2 || f->eoln)
            break;
        p[n++] = (char)CH(f);
        f->state = 0;
    }
    p[n] = 0;
}

void *p7_fbuf(p7file *f)
{
    if (f->mode == 1)
        fill(f);
    else if (f->mode == 2)
        f->last = 1;
    return f->buf;
}

static int rafile(p7file *f);
static long tfsize(p7file *f);

int p7_eof(p7file *f)
{
    if (turbo && f->mode == 3)
        return rafile(f) ? 1 : ftell(f->fp) >= tfsize(f);
    if (f->mode == 2)
        return 1;
    if (turbo && !PENDING && f->mode == 0)
        return ioerr(0, 103, 0);
    if (fill(f))
        return 1;
    return f->state == 2;
}

/* Turbo's eof of a text file: one that is not being read is error 104 */
int p7_teof(p7file *f)
{
    if (PENDING)
        return 1;
    tpfollow(f);
    if (f->mode == 3)
        return p7_eof(f);
    return fill(f) || f->state == 2;
}

/* Turbo's SeekEoln and SeekEof: eoln and eof past blanks and control
   characters (all below EBCDIC's blank), and for SeekEof past line
   ends */
int p7_seln(p7file *f)
{
    while (!fill(f) && f->state == 1 && !f->eoln && CH(f) <= ' ')
        f->state = 0;
    return f->state != 1 || f->eoln;
}

int p7_seof(p7file *f)
{
    while (!fill(f) && f->state == 1 && CH(f) <= ' ')
        f->state = 0;
    return f->state != 1;
}

int p7_eoln(p7file *f)
{
    if (fill(f))
        return 1;
    if (f->state == 2) {
        if (turbo)
            return 1;       /* Turbo: true at the end of the file */
        p7_err(15, 0);
    }
    return f->eoln != 0;
}

void p7_get(p7file *f)
{
    if (fill(f))
        return;
    if (f->state == 2) {
        ioerr(15, 100, 0);
        return;
    }
    f->state = 0;
}

void p7_put(p7file *f)
{
    if (wfile(f, 0))
        return;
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
    if (fill(f))
        return 0;
    if (f->state == 2) {
        if (turbo)
            return 26;      /* Turbo: ^Z at the end of the file */
        p7_err(15, 0);
    }
    if (turbo && f->eoln) {
        /* Turbo: a line end is a CR, then (unless it was one alone) an
           LF, #13 and #10 as the program writes them */
        if (f->eoln == 2)
            f->state = 0;
        else {
            f->eoln = 0;
            CH(f) = 10;
        }
        return 13;
    }
    c = CH(f);
    f->state = 0;
    return c;
}

void p7_rdln(p7file *f)
{
    if (fill(f))
        return;
    while (f->state != 2 && !f->eoln) {
        f->state = 0;
        if (fill(f))
            return;
    }
    if (f->state == 2) {
        if (turbo)
            return;         /* Turbo: readln at the end is no error */
        p7_err(15, 0);
    }
    f->state = 0;
}

/* blanks and line ends before a number: 0, or 1 when there is none */
static int skipblanks(p7file *f)
{
    if (fill(f))
        return 1;
    while (f->state == 1 && (CH(f) == ' ' || (turbo && CH(f) < ' '))) {
        f->state = 0;
        if (fill(f))
            return 1;
    }
    if (f->state == 2) {
        if (turbo)
            return 1;       /* Turbo: nothing read, no error */
        p7_err(15, 0);
    }
    return 0;
}

static int peekc(p7file *f)
{
    if (fill(f))
        return -1;
    return f->state == 1 && !f->eoln ? CH(f) : -1;
}

static int isdig(int c)
{
    return c >= '0' && c <= '9';
}

/* Turbo's number: the characters up to a blank, a control character or
   the end, taken whole and given to val; 0, or 1 when there is none */
static int tptoken(p7file *f, tstr *t)
{
    int n = 0;
    if (skipblanks(f))
        return 1;
    while (f->state == 1 && !f->eoln && CH(f) > ' ') {
        if (n < 255)
            t[++n] = CH(f);
        f->state = 0;
        if (fill(f))
            return 1;
    }
    t[0] = (tstr)n;
    return 0;
}

int p7_rdi(p7file *f)
{
    int neg = 0, c, any = 0;
    unsigned v = 0;
    if (turbo) {
        tstr t[256];
        if (tptoken(f, t))
            return 0;
        neg = p7_vali(t, &c);
        if (c)
            ioerr(17, 106, 0);
        return neg;
    }
    if (skipblanks(f))
        return 0;
    c = peekc(f);
    if (c == '+' || c == '-') {
        neg = c == '-';
        f->state = 0;
        c = peekc(f);
    }
    while (isdig(c)) {
        if (v > 214748364u || (v == 214748364u && (unsigned)(c - '0') > 7u + (unsigned)neg)) {
            ioerr(18, 106, 0);
            return 0;
        }
        v = v * 10 + (unsigned)(c - '0');
        any = 1;
        f->state = 0;
        c = peekc(f);
    }
    if (!any) {
        ioerr(17, 106, 0);
        return 0;
    }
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
    if (turbo) {
        tstr t[256];
        double r;
        if (tptoken(f, t))
            return 0;
        r = p7_valr(t, &c);
        if (c)
            ioerr(17, 106, 0);
        return r;
    }
    if (skipblanks(f))
        return 0;
    c = peekc(f);
#define BAD() do { ioerr(17, 106, 0); return 0; } while (0)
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
        BAD();
    if (c == '.') {
        NEXT();
        if (!isdig(c))
            BAD();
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
            BAD();
        e10 += eneg ? -ex : ex;
    }
#undef NEXT
#undef BAD
    /* past range: IOResult 106 to Turbo, as TP 5.5 */
    if (p7d_hfp_from_digits(dig, nd, e10, neg, &hi, &lo)) {
        ioerr(26, 106, 0);
        return 0;
    }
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
