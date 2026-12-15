#include <c64/vic.h>
#include <c64/cia.h>
#include <conio.h>
#include <stdlib.h>

#define GRID_W      10
#define GRID_H      10
#define GRID_N      100
#define MINE_COUNT  10

#define BOARD_X     15
#define BOARD_Y     6

#define SCREEN_RAM  ((unsigned char *)0x0400)
#define COLOR_RAM   ((unsigned char *)0xD800)

/* Cell state flags */
#define ST_HIDDEN   0
#define ST_REVEALED 1
#define ST_FLAGGED  2

/* Screen codes */
#define SC_SPACE    0x20
#define SC_TILE     0xA0  /* Reverse space block */
#define SC_FLAG     0x1A  /* 'Z' / marker */
#define SC_MINE     0x2A  /* '*' */
#define SC_ZERO     0x20  /* Blank for 0 adjacent mines */
#define SC_ONE      0x31  /* '1' */

static unsigned char mine[GRID_N];
static unsigned char state[GRID_N];
static unsigned char adj[GRID_N];
static unsigned char cx, cy;
static unsigned char game_over;
static unsigned char won;
static unsigned char flags_used;
static unsigned int rng_mix = 0xACE1u;

static unsigned char idx(unsigned char x, unsigned char y) {
    return (unsigned char)(y * GRID_W + x);
}

static void poke_cell(unsigned char x, unsigned char y, unsigned char sc, unsigned char col) {
    unsigned int offset = (unsigned int)(BOARD_Y + y) * 40u + (unsigned int)(BOARD_X + x);
    SCREEN_RAM[offset] = sc;
    COLOR_RAM[offset]  = col;
}

static void poke_str(unsigned char col_x, unsigned char row_y, const char *s, unsigned char col) {
    unsigned int offset = (unsigned int)row_y * 40u + (unsigned int)col_x;
    unsigned char i = 0;
    while (s[i] != 0) {
        char c = s[i];
        unsigned char sc;
        if (c >= 'A' && c <= 'Z') {
            sc = (unsigned char)(c - 'A' + 1);
        } else if (c >= 'a' && c <= 'z') {
            sc = (unsigned char)(c - 'a' + 1);
        } else if (c >= '0' && c <= '9') {
            sc = (unsigned char)(0x30 + (c - '0'));
        } else if (c == ':') {
            sc = 0x3A;
        } else if (c == '/') {
            sc = 0x2F;
        } else {
            sc = SC_SPACE;
        }
        SCREEN_RAM[offset + i] = sc;
        COLOR_RAM[offset + i]  = col;
        i++;
    }
}

static unsigned char count_adj(unsigned char x, unsigned char y) {
    unsigned char total = 0;
    signed char dx, dy;
    for (dy = -1; dy <= 1; dy++) {
        for (dx = -1; dx <= 1; dx++) {
            signed char nx = (signed char)x + dx;
            signed char ny = (signed char)y + dy;
            if (dx == 0 && dy == 0) continue;
            if (nx >= 0 && nx < GRID_W && ny >= 0 && ny < GRID_H) {
                if (mine[idx((unsigned char)nx, (unsigned char)ny)]) {
                    total++;
                }
            }
        }
    }
    return total;
}

static void seed_rng(void) {
    unsigned char lo = *((volatile unsigned char *)0xDC04u);
    unsigned char hi = *((volatile unsigned char *)0xD012u);
    unsigned int seed = ((unsigned int)hi << 8) ^ (unsigned int)lo ^ rng_mix;
    if (seed == 0) seed = 0xACE1u;
    srand(seed);
}

static void init_game(void) {
    unsigned char i, x, y, placed;

    for (i = 0; i < GRID_N; i++) {
        mine[i] = 0;
        state[i] = ST_HIDDEN;
        adj[i] = 0;
    }

    placed = 0;
    while (placed < MINE_COUNT) {
        unsigned char pos = (unsigned char)(rand() % GRID_N);
        if (!mine[pos]) {
            mine[pos] = 1;
            placed++;
        }
    }

    for (y = 0; y < GRID_H; y++) {
        for (x = 0; x < GRID_W; x++) {
            adj[idx(x, y)] = count_adj(x, y);
        }
    }

    cx = 0;
    cy = 0;
    game_over = 0;
    won = 0;
    flags_used = 0;
}

static void reveal_flood(unsigned char sx, unsigned char sy) {
    /* Iterative stack using bounded grid size */
    unsigned char stack_x[GRID_N];
    unsigned char stack_y[GRID_N];
    unsigned char sp = 0;

    unsigned char start_i = idx(sx, sy);
    if (state[start_i] != ST_HIDDEN) return;

    state[start_i] = ST_REVEALED;
    stack_x[sp] = sx;
    stack_y[sp] = sy;
    sp++;

    while (sp > 0) {
        signed char dx, dy;
        sp--;
        unsigned char x = stack_x[sp];
        unsigned char y = stack_y[sp];

        if (adj[idx(x, y)] != 0) continue;

        for (dy = -1; dy <= 1; dy++) {
            for (dx = -1; dx <= 1; dx++) {
                signed char nx = (signed char)x + dx;
                signed char ny = (signed char)y + dy;
                if (nx >= 0 && nx < GRID_W && ny >= 0 && ny < GRID_H) {
                    unsigned char ni = idx((unsigned char)nx, (unsigned char)ny);
                    if (state[ni] == ST_HIDDEN && !mine[ni]) {
                        state[ni] = ST_REVEALED;
                        if (sp < GRID_N) {
                            stack_x[sp] = (unsigned char)nx;
                            stack_y[sp] = (unsigned char)ny;
                            sp++;
                        }
                    }
                }
            }
        }
    }
}

static void check_win(void) {
    unsigned char i, hidden_safe = 0;
    for (i = 0; i < GRID_N; i++) {
        if (!mine[i] && state[i] != ST_REVEALED) {
            hidden_safe++;
        }
    }
    if (hidden_safe == 0) {
        won = 1;
        game_over = 1;
    }
}

static unsigned char number_color(unsigned char n) {
    switch (n) {
        case 1: return 14; /* Light blue */
        case 2: return 5;  /* Green */
        case 3: return 2;  /* Red */
        case 4: return 6;  /* Blue */
        case 5: return 8;  /* Orange */
        default: return 7; /* Yellow */
    }
}

static void draw_board(void) {
    unsigned char x, y;
    for (y = 0; y < GRID_H; y++) {
        for (x = 0; x < GRID_W; x++) {
            unsigned char i = idx(x, y);
            unsigned char is_cur = (x == cx && y == cy);
            unsigned char sc = SC_TILE;
            unsigned char col = 15; /* Light grey */

            if (game_over && mine[i]) {
                sc = SC_MINE;
                col = won ? 5 : 10; /* Green if won, light red if boom */
            } else if (state[i] == ST_REVEALED) {
                if (adj[i] == 0) {
                    sc = SC_ZERO;
                    col = 11; /* Dark grey */
                } else {
                    sc = (unsigned char)(SC_ONE + (adj[i] - 1));
                    col = number_color(adj[i]);
                }
            } else if (state[i] == ST_FLAGGED) {
                sc = SC_FLAG;
                col = 7; /* Yellow */
            }

            if (is_cur) {
                sc ^= 0x80u; /* Reverse-video character so underlying glyph stays visible */
                col = 1;     /* White */
            }

            poke_cell(x, y, sc, col);
        }
    }
}

static void draw_hud(void) {
    char status_buf[18];
    unsigned char rem = (flags_used <= MINE_COUNT) ? (unsigned char)(MINE_COUNT - flags_used) : 0;

    poke_str(12, 2, "MINESWEEPER 10X10", 1);

    status_buf[0] = 'M';
    status_buf[1] = 'I';
    status_buf[2] = 'N';
    status_buf[3] = 'E';
    status_buf[4] = 'S';
    status_buf[5] = ':';
    status_buf[6] = (char)('0' + (rem / 10));
    status_buf[7] = (char)('0' + (rem % 10));
    status_buf[8] = ' ';
    status_buf[9] = ' ';
    status_buf[10] = 0;
    poke_str(BOARD_X, 4, status_buf, 7);

    if (game_over) {
        poke_str(BOARD_X, 18, won ? "YOU WIN!  R:NEW  " : "BOOM!     R:NEW  ", won ? 5 : 10);
    } else {
        poke_str(BOARD_X, 18, "WASD MOVE RET FLP", 14);
        poke_str(BOARD_X, 19, "F FLAG    R RST  ", 14);
    }
}

static void clear_screen(void) {
    unsigned int i;
    for (i = 0; i < 1000; i++) {
        SCREEN_RAM[i] = SC_SPACE;
        COLOR_RAM[i]  = 14;
    }
}

int main(void) {
    vic.color_border = 11; /* Dark grey */
    vic.color_back   = 0;  /* Black */

    clear_screen();
    seed_rng();
    init_game();

    while (1) {
        char k;
        draw_hud();
        draw_board();

        while (!kbhit()) {
            rng_mix++;
        }
        k = getch();
        rng_mix ^= (unsigned int)(unsigned char)k;

        if (k == 'r' || k == 'R') {
            clear_screen();
            seed_rng();
            init_game();
            continue;
        }

        if (game_over) continue;

        if ((k == 'w' || k == 'W' || k == 'i' || k == 'I' || k == 0x91) && cy > 0) cy--;
        else if ((k == 's' || k == 'S' || k == 'k' || k == 'K' || k == 0x11) && cy < GRID_H - 1) cy++;
        else if ((k == 'a' || k == 'A' || k == 'j' || k == 'J' || k == 0x9D) && cx > 0) cx--;
        else if ((k == 'd' || k == 'D' || k == 'l' || k == 'L' || k == 0x1D) && cx < GRID_W - 1) cx++;
        else if (k == 'f' || k == 'F') {
            unsigned char i = idx(cx, cy);
            if (state[i] == ST_HIDDEN) {
                state[i] = ST_FLAGGED;
                flags_used++;
            } else if (state[i] == ST_FLAGGED) {
                state[i] = ST_HIDDEN;
                if (flags_used > 0) flags_used--;
            }
        } else if (k == 'g' || k == 'G') {
            unsigned char i = idx(cx, cy);
            if (state[i] == ST_HIDDEN) {
                if (mine[i]) {
                    state[i] = ST_REVEALED;
                    game_over = 1;
                    won = 0;
                } else {
                    reveal_flood(cx, cy);
                    check_win();
                }
            }
        }
    }
}