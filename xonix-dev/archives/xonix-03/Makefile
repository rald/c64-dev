.PHONY: all run clean

all: xonix.prg

xonix.prg: xonix.c
	cl65 -tc64 -o xonix.prg xonix.c

run:
	x64sc xonix.prg

clean:
	rm -f xonix.prg
