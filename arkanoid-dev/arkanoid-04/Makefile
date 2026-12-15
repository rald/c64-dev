.PHONY: all run clean

all: arkanoid.prg

arkanoid.prg: arkanoid.c
	oscar64 -tm=c64 -O2 -o=arkanoid.prg arkanoid.c

run:
	x64sc arkanoid.prg

clean:
	rm -f arkanoid.prg arkanoid.asm arkanoid.int arkanoid.lbl arkanoid.map

