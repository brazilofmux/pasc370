#!/usr/bin/env python3
"""manual.py -- the PASC370 reference manual (docs/manual): its examples
held to the compiler, and the book made from its chapters (fort370's
bench/manual.py, made over for Pascal).

    python3 -I bench/manual.py check          # every example, by out/pasc370
    python3 -I bench/manual.py build [html|pdf|all]
    python3 -I bench/manual.py run            # the .run examples on MVS

The chapters are docs/manual/*.md in the order docs/manual/manual.yaml
lists them.  An example is a fenced code block whose first class is
`pascal`; what it must do is in its other classes and attributes:

    ```{.pascal .compile}   a whole program (or unit): no error, no
                            message
    ```{.pascal .error expect="not declared"}
                            refused, with that in a message
    ```{.pascal}            a fragment: shown, not compiled
    ```{.pascal .compile .run}
                            also run on MVS by `run`: the code block
                            after it, ```{.output}```, is what the
                            program writes on output (SYSPRINT),
                            blank lines before the first line and
                            trailing blanks aside; a ```{.input}```
                            block between them is its input (SYSIN)

A Turbo Pascal example begins {$MODE TURBO}, as a program for PASC370
does; one that uses units is compiled after their interfaces, as
bench/run370.py compiles the tests.  `check` holds every line of every
code block to 72 columns: a source line PASC370 reads on MVS, and what
the PDF's page holds.  It runs in `make test` and needs only the host
compiler; `run` needs TK5 up, ~/mvsops/bin's tk5-run, and as370 and
cc370 on PATH (bench/run370.py: the program built on the host, run
on MVS).

`build` writes out/manual/pasc370.md (the chapters joined, the commit
in the title block), pasc370.html by the host's pandoc, and pasc370.pdf
by pandoc and xelatex in a container (podman, the image
localhost/pandoc, --network=none: no TeX on the host).
"""
import os, re, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'bench'))
import run370

MAN = os.path.join(ROOT, 'docs', 'manual')
OUT = os.path.join(ROOT, 'out', 'manual')
# the host compiler: pasc370.exe on Windows, whatever os.name the Python
# there says (MSYS2's is not 'nt')
PASC = os.path.join(ROOT, 'out', 'pasc370')
if not os.path.exists(PASC) and os.path.exists(PASC + '.exe'):
    PASC += '.exe'
KINDS = ('compile', 'error')


def config():
    """manual.yaml: a few `key: value` lines and a `chapters:` list of
    `- file.md` (no YAML library: the stdlib only)."""
    meta, chapters, inlist = {}, [], False
    for line in open(os.path.join(MAN, 'manual.yaml'), encoding='utf-8'):
        line = line.rstrip('\n')
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        if line.startswith('chapters:'):
            inlist = True
            continue
        if inlist and line.lstrip().startswith('- '):
            chapters.append(line.lstrip()[2:].split('#')[0].strip())
            continue
        inlist = False
        k, _, v = line.partition(':')
        meta[k.strip()] = v.strip().strip('"')
    return meta, chapters


FENCE = re.compile(r'^```\{([^}]*)\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)
ATTR = re.compile(r'(\.[\w-]+)|(#[\w-]+)|([\w-]+)="([^"]*)"')
CODE = re.compile(r'^```[^\n]*\n(.*?)^```[ \t]*$', re.M | re.S)
INPUT = re.compile(r'\s*```\{\.input\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)
OUTPUT = re.compile(r'\s*```\{\.output\}[ \t]*\n(.*?)^```[ \t]*$', re.M | re.S)


def long_lines(path):
    text = open(path, encoding='utf-8').read()
    for m in CODE.finditer(text):
        first = text.count('\n', 0, m.start(1)) + 1
        for i, l in enumerate(m.group(1).split('\n')):
            if len(l) > 72:
                yield first + i


def parse(head):
    classes, attrs = [], {}
    for c, i, k, v in ATTR.findall(head):
        if c: classes.append(c[1:])
        elif k: attrs[k] = v
    return classes, attrs


def examples(path):
    text = open(path, encoding='utf-8').read()
    for m in FENCE.finditer(text):
        classes, attrs = parse(m.group(1))
        if not classes or classes[0] != 'pascal':
            continue
        line = text.count('\n', 0, m.start()) + 1
        yield line, classes[1:], attrs, m.group(2), text, m.end()


def compile_one(src):
    """(errors, messages): a Turbo program that uses units compiled
    after their interfaces, as the tests are; each unit on its own"""
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 'ex.pas')
        open(p, 'w', encoding='utf-8').write(src)
        streams = [p]
        if src.startswith(run370.MODE) and run370.usesof(src):
            plan = run370.unitplan(p)
            if plan is None:
                return 1, 'a unit it uses was not found'
            streams = []
            for u, f, ustream in plan[1]:
                up = os.path.join(d, u + '.pas')
                open(up, 'w', encoding='utf-8').write(ustream)
                streams.append(up)
            open(p, 'w', encoding='utf-8').write(plan[0])
            streams.append(p)
        errs, msgs = 0, []
        for s in streams:
            asm = s[:-4] + '.asm'
            r = subprocess.run([PASC, s, asm], capture_output=True, text=True, cwd=d)
            last = ''
            if os.path.exists(asm):
                last = open(asm, encoding='utf-8').read().rstrip('\n').split('\n')[-1]
            m = re.match(r'\* pasc370: (\d+) errors', last)
            errs += int(m.group(1)) if m else 1
            msgs.append((r.stdout + r.stderr).strip())
        return errs, '\n'.join(x for x in msgs if x)


def check():
    if not os.path.exists(PASC):
        sys.exit('manual: out/pasc370 is not built (make)')
    meta, chapters = config()
    n = bad = 0
    for ch in chapters:
        path = os.path.join(MAN, ch)
        for line in long_lines(path):
            bad += 1
            print(f'FAIL {ch}:{line}: a line of code past 72 columns')
        for line, cls, attrs, src, _, _ in examples(path):
            kinds = [c for c in cls if c in KINDS]
            if not kinds:
                continue                       # a fragment
            k, want = kinds[0], attrs.get('expect', '')
            n += 1
            errs, msg = compile_one(src)
            why = None
            if k == 'compile' and errs:
                why = f'expected no error, got {errs}: {msg[:200]}'
            elif k == 'compile' and msg:
                why = f'expected no message, got: {msg[:200]}'
            elif k == 'error' and not errs:
                why = 'expected an error, got none'
            elif k == 'error' and want not in msg:
                why = f'expected "{want}", got: {msg[:200]}'
            if why:
                bad += 1
                print(f'FAIL {ch}:{line}: {why}')
    print(f'manual: {n} examples, {bad} failures')
    return bad == 0


def runs():
    """The .run examples: (name, chapter:line, source, expected lines,
    input)."""
    meta, chapters = config()
    for ch in chapters:
        k = 0
        for line, cls, attrs, src, text, end in examples(os.path.join(MAN, ch)):
            if 'run' not in cls:
                continue
            where = f'{ch}:{line}'
            inp = INPUT.match(text, end)
            o = OUTPUT.match(text, inp.end() if inp else end)
            if not o:
                yield None, where, None, None, None
                continue
            name = 'M' + ch[:2].upper() + chr(ord('A') + k)
            k += 1
            yield (name, where, src, o.group(1).rstrip('\n').split('\n'),
                   inp.group(1) if inp else None)


def run():
    """Each .run example built on the host and run on MVS in one job
    (bench/run370.py), what it writes held to its {.output} block."""
    d = os.path.join(OUT, 'run')
    os.makedirs(d, exist_ok=True)
    for f in os.listdir(d):
        os.remove(os.path.join(d, f))
    todo, bad, args = [], 0, []
    for name, where, src, want, inp in runs():
        if name is None:
            print(f'FAIL {where}: a .run example with no {{.output}} block after it')
            bad += 1
            continue
        p = os.path.join(d, name + '.pas')
        open(p, 'w', encoding='utf-8').write(src)
        a = p
        if inp is not None:
            ip = os.path.join(d, name + '.in')
            # run370 makes a card of each line, and of what follows
            # the last line end: none, so the input is the block's lines
            open(ip, 'w', encoding='utf-8').write(inp[:-1] if inp.endswith('\n') else inp)
            a += ':' + ip
        args.append(a)
        todo.append((name, where, want))
    for i in range(0, len(args), 18):      # 12 steps an example; a job takes 255
        subprocess.run([sys.executable, '-I', os.path.join(ROOT, 'bench', 'run370.py'),
                        '--out', d] + args[i:i + 18])
    for name, where, want in todo:
        f = os.path.join(d, name + '.out')
        got = None
        if os.path.exists(f):
            got = [l.rstrip() for l in open(f, encoding='utf-8', errors='replace')
                   .read().split('\n')]
            while got and not got[0]: got.pop(0)
            while got and not got[-1]: got.pop()
        want = [l.rstrip() for l in want]
        if got != want:
            bad += 1
            rc = os.path.join(d, name + '.rc')
            why = open(rc).read().strip() if os.path.exists(rc) else 'no output found'
            print(f'FAIL {where} ({name}): {"the output differs" if got is not None else why}')
            for l in got or []: print('   got | ' + l)
            for l in want: print('  want | ' + l)
    print(f'manual: {len(todo)} run on MVS, {bad} failures')
    return bad == 0


def assemble():
    meta, chapters = config()
    os.makedirs(OUT, exist_ok=True)
    commit = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%h %cs'],
                            capture_output=True, text=True).stdout.split()
    head = ['---']
    for k in ('title', 'subtitle', 'author'):
        if k in meta:
            head.append(f'{k}: "{meta[k]}"')
    if commit:
        head.append(f'date: "{meta.get("status", "")} -- from {commit[0]}, {commit[1]}"')
    head.append('---\n')
    parts = ['\n'.join(head)]
    for ch in chapters:
        parts.append(open(os.path.join(MAN, ch), encoding='utf-8').read().rstrip('\n') + '\n')
    md = os.path.join(OUT, 'pasc370.md')
    open(md, 'w', encoding='utf-8').write('\n'.join(parts))
    return md


def build(what):
    md = assemble()
    common = ['-f', 'markdown', '--toc', '--toc-depth=2', '--number-sections']
    if what in ('html', 'all'):
        r = subprocess.run(['pandoc'] + common + [
            '-s', '--embed-resources', '--css', os.path.join(MAN, 'manual.css'),
            md, '-o', os.path.join(OUT, 'pasc370.html')])
        if r.returncode: sys.exit('manual: pandoc (html) failed')
        print('manual: out/manual/pasc370.html')
    if what in ('pdf', 'all'):
        rel = lambda p: os.path.relpath(p, ROOT)
        r = subprocess.run(['podman', 'run', '--rm', '--network=none',
                            '-v', f'{ROOT}:/data', '-w', '/data', 'localhost/pandoc'] + common + [
            '--pdf-engine=xelatex',
            '-V', 'documentclass=report', '-V', 'papersize=letter',
            '-V', 'geometry=margin=1in', '-V', 'fontsize=10pt',
            '-V', 'mainfont=DejaVu Serif', '-V', 'sansfont=DejaVu Sans',
            '-V', 'monofont=DejaVu Sans Mono', '-V', 'monofontoptions=Scale=0.85',
            '-V', 'colorlinks=true',
            '--include-in-header', rel(os.path.join(MAN, 'header.tex')),
            rel(md), '-o', rel(os.path.join(OUT, 'pasc370.pdf'))])
        if r.returncode: sys.exit('manual: pandoc (pdf, in the container) failed')
        print('manual: out/manual/pasc370.pdf')


def main():
    a = sys.argv[1:]
    if not a: sys.exit(__doc__)
    if a[0] == 'check':
        sys.exit(0 if check() else 1)
    if a[0] == 'run':
        sys.exit(0 if run() else 1)
    if a[0] == 'build':
        build(a[1] if len(a) > 1 else 'all')
        return
    sys.exit(__doc__)


if __name__ == '__main__':
    main()
