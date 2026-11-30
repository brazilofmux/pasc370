# pasc370 -- ISO 7185 Pascal for MVS 3.8j.
#
#   make            out/pasc370, the cross compiler (Free Pascal -Miso seeds it)
#   make runtime    the run-time's objects, out/rt (cc370 and as370)
#   make check      p7's tests compiled here and run on MVS (tk5-run)
#   make mvs        the MVS package, out/mvs: PASC370.xmit (the compiler as
#                   a load module) and PASCRT.xmit and PASCRT.upd (the
#                   run-time as an autocall library; bench/mkrtlib.py)

all: out/pasc370

out/pasc370: src/*.pas src/s370/*.pas build.sh
	./build.sh

# The clock is pinned (as370 and ld370 stamp the date and time into the
# deck and the module), so two builds of the same source are the same
# bytes and a package's SHA256 reproduces; MVSDATE/MVSTIME choose it.
MVSDATE ?= 26334
MVSTIME ?= 120000
MVSCLOCK = ASMDATE=11/30/26 ASMTIME=12.00 LDDATE=$(MVSDATE) LDTIME=$(MVSTIME)

runtime: out/rt/p7rt.o out/rt/p7main.o out/rt/p7stub.o out/rt/p7dtoa.o

out/rt/%.o: runtime/%.c runtime/p7dtoa.h
	@mkdir -p out/rt
	$(MVSCLOCK) cc370 -O1 -c -o $@ $<

out/rt/p7stub.o: runtime/p7stub.asm
	@mkdir -p out/rt
	$(MVSCLOCK) as370 -o $@ $<

mvs: out/mvs/PASC370.xmit out/mvs/PASCRT.upd

# The compiler, compiled by itself (the host build), as an MVS load module
out/mvs/PASC370.xmit: out/pasc370 runtime
	@mkdir -p out/mvs
	out/pasc370 out/pasc370.pas out/mvs/pasc370.asm
	tail -1 out/mvs/pasc370.asm | grep -q '^\* pasc370: 0 errors$$'
	$(MVSCLOCK) as370 -o out/mvs/pasc370.o out/mvs/pasc370.asm
	cd out/mvs && $(MVSCLOCK) cc370 -o PASC370 pasc370.o ../rt/p7main.o \
	    ../rt/p7rt.o ../rt/p7stub.o ../rt/p7dtoa.o \
	    -Wl,--sparse-text -flinker-output=xmit

# The run-time library for MVS: PASCRT.upd (IEBUPDTE input) and
# PASCRT.xmit (TSO TRANSMIT), the same PDS
out/mvs/PASCRT.upd: out/pasc370 runtime bench/mkrtlib.py bench/xmitpds.py
	@mkdir -p out/mvs
	$(MVSCLOCK) python3 -I bench/mkrtlib.py $@

check: all runtime
	sh tests/run-tests.sh

.PHONY: all runtime check mvs
