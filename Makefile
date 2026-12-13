# pasc370 -- ISO 7185 Pascal for MVS 3.8j.
#
#   make            out/pasc370, the cross compiler (Free Pascal -Miso seeds it)
#   make check-asm  every test program compiles to exactly the assembler
#                   committed beside it, and the compiler's own source to
#                   the assembler tests/pasc370.sha256 names
#   make test       the host checks: every refusal test refused with its
#                   message; the run-time's decimal conversions held to
#                   exact arithmetic
#   make asm        rewrite the committed assembler after a deliberate change
#   make runtime    the run-time's objects, out/rt (cc370 and as370)
#   make check      p7's tests compiled here and run on MVS (tk5-run)
#   make mvs        the MVS package, out/mvs: PASC370.xmit (the compiler as
#                   a load module) and PASCRT.xmit and PASCRT.upd (the
#                   run-time as an autocall library; bench/mkrtlib.py),
#                   and PASC370.aws, all of it on a tape

all: out/pasc370

out/pasc370: src/*.pas src/s370/*.pas build.sh
	./build.sh

# The clock is pinned (as370 and ld370 stamp the date and time into the
# deck and the module), so two builds of the same source are the same
# bytes and a package's SHA256 reproduces; MVSDATE/MVSTIME choose it.
MVSDATE ?= 26334
MVSTIME ?= 120000
MVSCLOCK = ASMDATE=11/30/26 ASMTIME=12.00 LDDATE=$(MVSDATE) LDTIME=$(MVSTIME)

check-asm: out/pasc370
	@sh tests/check-asm.sh

asm: out/pasc370
	@sh tests/check-asm.sh --update

test: out/pasc370
	@sh tests/host/errs.sh
	@CC="$(CC)" sh tests/host/dtoa.sh
	@python3 -I bench/manual.py check

# The reference manual (docs/manual): out/manual/pasc370.html by pandoc,
# pasc370.pdf by pandoc and xelatex in a container (bench/manual.py).
# manual-run runs its .run examples on MVS (TK5 up) and checks their output.
manual: out/pasc370
	python3 -I bench/manual.py build

manual-run: out/pasc370 runtime
	python3 -I bench/manual.py run

runtime: out/rt/p7rt.o out/rt/p7main.o out/rt/p7stub.o out/rt/p7dos.o out/rt/p7dtoa.o

out/rt/%.o: runtime/%.c runtime/p7dtoa.h
	@mkdir -p out/rt
	$(MVSCLOCK) cc370 -O1 -c -o $@ $<

out/rt/p7dos.o: runtime/p7dos.asm
	@mkdir -p out/rt
	$(MVSCLOCK) as370 -o $@ $<

out/rt/p7stub.o: runtime/p7stub.asm
	@mkdir -p out/rt
	$(MVSCLOCK) as370 -o $@ $<

mvs: out/mvs/PASC370.xmit out/mvs/PASCRT.upd out/mvs/UNITS.xmit out/mvs/PASC370.aws

# The package on a standard-label tape for Hercules: IEBCOPY loads the
# libraries from it with no file transfer (bench/mktape.py)
out/mvs/PASC370.aws: out/mvs/PASC370.xmit out/mvs/PASCRT.upd out/mvs/UNITS.xmit jcl/PASCLG.jcl jcl/PASCC.jcl bench/mktape.py Makefile
	python3 -I bench/mktape.py out/mvs/PASC370.aws

# The compiler, compiled by itself (the host build), as an MVS load module
out/mvs/PASC370.xmit: out/pasc370 runtime
	@mkdir -p out/mvs
	out/pasc370 out/pasc370.pas out/mvs/pasc370.asm
	tail -1 out/mvs/pasc370.asm | grep -q '^\* pasc370: 0 errors$$'
	$(MVSCLOCK) as370 -o out/mvs/pasc370.o out/mvs/pasc370.asm
	cd out/mvs && $(MVSCLOCK) cc370 -o PASC370 pasc370.o ../rt/p7main.o \
	    ../rt/p7rt.o ../rt/p7stub.o ../rt/p7dos.o ../rt/p7dtoa.o \
	    -Wl,--sparse-text -flinker-output=xmit

# The run-time library for MVS: PASCRT.upd (IEBUPDTE input) and
# PASCRT.xmit (TSO TRANSMIT), the same PDS
out/mvs/PASCRT.upd: out/pasc370 runtime bench/mkrtlib.py bench/xmitpds.py
	@mkdir -p out/mvs
	$(MVSCLOCK) python3 -I bench/mkrtlib.py $@

# Turbo's units for MVS: UNITS.xmit (their source, which PASC370 reads
# by name from ULIB) and UNITOBJ.xmit (their objects, for INCLUDE)
out/mvs/UNITS.xmit: out/pasc370 runtime bench/mkunits.py bench/xmitpds.py units/*.pas
	@mkdir -p out/mvs
	$(MVSCLOCK) python3 -I bench/mkunits.py

check: all runtime
	sh tests/run-tests.sh

.PHONY: all check-asm asm test runtime check mvs manual manual-run
