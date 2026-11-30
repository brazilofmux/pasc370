# pasc370 -- ISO 7185 Pascal for MVS 3.8j.
#
#   make            out/pasc370, the cross compiler (Free Pascal -Miso seeds it)
#   make runtime    the run-time's objects, out/rt (cc370 and as370)
#   make check      p7's tests compiled here and run on MVS (tk5-run)

all: out/pasc370

out/pasc370: src/*.pas src/s370/*.pas build.sh
	./build.sh

runtime: out/rt/p7rt.o out/rt/p7main.o out/rt/p7stub.o out/rt/p7dtoa.o

out/rt/%.o: runtime/%.c runtime/p7dtoa.h
	@mkdir -p out/rt
	cc370 -O1 -c -o $@ $<

out/rt/p7stub.o: runtime/p7stub.asm
	@mkdir -p out/rt
	as370 -o $@ $<

check: all runtime
	sh tests/run-tests.sh

.PHONY: all runtime check
