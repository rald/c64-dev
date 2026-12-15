.PHONY: all run clean

all: minesweeper.prg

minesweeper.prg: minesweeper.c
	oscar64 -tm=c64 -O2 -o=minesweeper.prg minesweeper.c

run:
	x64sc minesweeper.prg

clean:
	rm -f minesweeper.prg minesweeper.asm minesweeper.int minesweeper.lbl minesweeper.map

