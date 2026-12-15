.PHONY: all run clean

all: tetris.prg

tetris.prg: tetris.c
	oscar64 -tm=c64 -O2 -o=tetris.prg tetris.c

run:
	x64sc tetris.prg

clean:
	rm -f tetris.prg tetris.asm tetris.int tetris.lbl tetris.map

