.PHONY: all run clean

all: xonix.prg

xonix.prg: xonix.c
	oscar64 -tm=c64 -O2 -o=xonix.prg xonix.c

run:
	x64sc xonix.prg

clean:
	rm -f xonix.prg xonix.asm xonix.int xonix.lbl xonix.map

