#include <stdio.h>
#include <stdbool.h>
#include <conio.h>
#include <time.h>

#define GRID_WIDTH       40
#define GRID_HEIGHT      23
#define GRID_CELLS       (GRID_WIDTH * GRID_HEIGHT)
#define PLAYFIELD_MIN_X  0
#define PLAYFIELD_MAX_X  (GRID_WIDTH - 1)
#define PLAYFIELD_MIN_Y  0
#define PLAYFIELD_MAX_Y  (GRID_HEIGHT - 1)
#define HUD_Y            23
#define STEP_DELAY       (CLOCKS_PER_SEC / 10)
#define ENEMY_STEP_DELAY (STEP_DELAY * 2)
#define MAX_ENEMIES      4
#define WIN_PCT          75U
#define PLAYER_GLYPH     'X'
#define ENEMY_GLYPH      'O'

typedef enum {
    CELL_OPEN = 0,
    CELL_CLAIMED,
    CELL_TRAIL,
    CELL_PROTECTED_OPEN /* Open space reachable by an active enemy (not captured). */
} CellType;

typedef struct {
    int x;
    int y;
    int vx;
    int vy;
    bool drawing_trail;
} Player;

typedef struct {
    int x;
    int y;
    int vx;
    int vy;
} Enemy;

typedef struct {
    bool quit;
    bool game_over;
    bool stage_cleared;
    clock_t last_step;
    clock_t last_enemy_step;
    unsigned char claimed_pct;
    Player player;
    Enemy enemies[MAX_ENEMIES];
} GameState;

static CellType grid[GRID_HEIGHT][GRID_WIDTH];
static CellType flood[GRID_HEIGHT][GRID_WIDTH];
static unsigned char stack_x[GRID_CELLS];
static unsigned char stack_y[GRID_CELLS];
static int flood_sp;

static void put_char_xy(int x, int y, char ch) {
    gotoxy(x, y);
    putch(ch);
}

static char cell_glyph(CellType cell) {
    switch (cell) {
        case CELL_CLAIMED:
            return '#';
        case CELL_TRAIL:
            return '+';
        case CELL_PROTECTED_OPEN:
        case CELL_OPEN:
        default:
            return ' ';
    }
}

static bool is_safe_cell(CellType cell) {
    return cell == CELL_CLAIMED;
}

static bool is_round_over(const GameState *state) {
    return state->game_over || state->stage_cleared;
}

static void update_claimed_pct(GameState *state) {
    int x, y;
    unsigned int claimed = 0;

    for (y = 0; y < GRID_HEIGHT; ++y) {
        for (x = 0; x < GRID_WIDTH; ++x) {
            if (grid[y][x] == CELL_CLAIMED) {
                claimed++;
            }
        }
    }

    state->claimed_pct = (unsigned char)(((unsigned long)claimed * 100UL) / GRID_CELLS);
    if (state->claimed_pct >= WIN_PCT) {
        state->stage_cleared = true;
    }
}

static void init_grid(void) {
    int x, y;

    for (y = 0; y < GRID_HEIGHT; ++y) {
        for (x = 0; x < GRID_WIDTH; ++x) {
            if (x == PLAYFIELD_MIN_X || x == PLAYFIELD_MAX_X ||
                y == PLAYFIELD_MIN_Y || y == PLAYFIELD_MAX_Y) {
                grid[y][x] = CELL_CLAIMED;
            } else {
                grid[y][x] = CELL_OPEN;
            }
        }
    }
}

static void init_enemies(GameState *state) {
    static const int start_x[MAX_ENEMIES] = { 10, 28, 14, 24 };
    static const int start_y[MAX_ENEMIES] = {  6,  7, 16, 15 };
    static const int start_vx[MAX_ENEMIES] = {  1, -1,  1, -1 };
    static const int start_vy[MAX_ENEMIES] = {  1,  1, -1, -1 };
    int i;

    for (i = 0; i < MAX_ENEMIES; ++i) {
        state->enemies[i].x = start_x[i];
        state->enemies[i].y = start_y[i];
        state->enemies[i].vx = start_vx[i];
        state->enemies[i].vy = start_vy[i];
    }
}

static void draw_enemies(const GameState *state) {
    int i;

    for (i = 0; i < MAX_ENEMIES; ++i) {
        put_char_xy(state->enemies[i].x, state->enemies[i].y, ENEMY_GLYPH);
    }
}

static void draw_grid(const GameState *state) {
    int x, y;

    for (y = 0; y < GRID_HEIGHT; ++y) {
        for (x = 0; x < GRID_WIDTH; ++x) {
            put_char_xy(x, y, cell_glyph(grid[y][x]));
        }
    }
    draw_enemies(state);
    put_char_xy(state->player.x, state->player.y, PLAYER_GLYPH);
}

static void draw_hud(const GameState *state) {
    gotoxy(0, HUD_Y);
    if (state->stage_cleared) {
        printf("CLEAR %3u%% R:AGAIN Q:QUIT  ", (unsigned int)state->claimed_pct);
    } else if (state->game_over) {
        printf("DEAD  %3u%% R:AGAIN Q:QUIT  ", (unsigned int)state->claimed_pct);
    } else {
        printf("POS %02d:%02d %3u%%             ",
               state->player.x,
               state->player.y,
               (unsigned int)state->claimed_pct);
    }
}

static void reset_flood_grid(void) {
    int x, y;

    flood_sp = 0;
    for (y = 0; y < GRID_HEIGHT; ++y) {
        for (x = 0; x < GRID_WIDTH; ++x) {
            flood[y][x] = grid[y][x];
        }
    }
}

static bool push_flood_cell(int x, int y) {
    if (x < PLAYFIELD_MIN_X || x > PLAYFIELD_MAX_X ||
        y < PLAYFIELD_MIN_Y || y > PLAYFIELD_MAX_Y) {
        return false;
    }
    if (flood[y][x] != CELL_OPEN || flood_sp >= GRID_CELLS) {
        return false;
    }

    flood[y][x] = CELL_PROTECTED_OPEN;
    stack_x[flood_sp] = (unsigned char)x;
    stack_y[flood_sp] = (unsigned char)y;
    flood_sp++;
    return true;
}

/* Marks every open cell reachable from (start_x, start_y) as protected. */
static void flood_from(int start_x, int start_y) {
    int cx, cy;

    flood_sp = 0;
    if (!push_flood_cell(start_x, start_y)) {
        return;
    }

    while (flood_sp > 0) {
        flood_sp--;
        cx = stack_x[flood_sp];
        cy = stack_y[flood_sp];

        push_flood_cell(cx - 1, cy);
        push_flood_cell(cx + 1, cy);
        push_flood_cell(cx, cy - 1);
        push_flood_cell(cx, cy + 1);
    }
}

/* Seed flood-fill from each enemy so any open region holding an enemy stays open. */
static void seed_enemy_regions(const GameState *state) {
    int i;

    for (i = 0; i < MAX_ENEMIES; ++i) {
        flood_from(state->enemies[i].x, state->enemies[i].y);
    }
}

/* Converts trail cells and unprotected open cells into claimed territory. */
static void apply_territory_capture(void) {
    int x, y;

    for (y = 0; y < GRID_HEIGHT; ++y) {
        for (x = 0; x < GRID_WIDTH; ++x) {
            if (grid[y][x] == CELL_TRAIL ||
                (grid[y][x] == CELL_OPEN && flood[y][x] == CELL_OPEN)) {
                grid[y][x] = CELL_CLAIMED;
            }
        }
    }
}

static void capture_territory(GameState *state) {
    reset_flood_grid();
    seed_enemy_regions(state);
    apply_territory_capture();
    update_claimed_pct(state);
    draw_grid(state);
}

static bool is_opposite_direction(const Player *p, int vx, int vy) {
    return (p->vx != 0 && vx == -p->vx) || (p->vy != 0 && vy == -p->vy);
}

static void set_direction(GameState *state, int vx, int vy) {
    Player *p = &state->player;

    if (p->drawing_trail && is_opposite_direction(p, vx, vy)) {
        return;
    }

    p->vx = vx;
    p->vy = vy;
}

static void start_round(GameState *state) {
    state->quit = false;
    state->game_over = false;
    state->stage_cleared = false;
    state->last_step = clock();
    state->last_enemy_step = state->last_step;
    state->player.x = PLAYFIELD_MIN_X;
    state->player.y = PLAYFIELD_MIN_Y;
    state->player.vx = 0;
    state->player.vy = 0;
    state->player.drawing_trail = false;

    clrscr();
    init_grid();
    init_enemies(state);
    update_claimed_pct(state);
    draw_grid(state);
    draw_hud(state);
}

static void handle_input(GameState *state) {
    int k;

    if (!kbhit()) {
        return;
    }

    k = getch();
    if (k == 'q' || k == 'Q') {
        state->quit = true;
        return;
    }

    if (is_round_over(state)) {
        if (k == 'r' || k == 'R') {
            start_round(state);
        }
        return;
    }

    switch (k) {
        case 'w':
        case 'W':
            set_direction(state, 0, -1);
            break;
        case 's':
        case 'S':
            set_direction(state, 0, 1);
            break;
        case 'a':
        case 'A':
            set_direction(state, -1, 0);
            break;
        case 'd':
        case 'D':
            set_direction(state, 1, 0);
            break;
        default:
            break;
    }
}

static void init_game(GameState *state) {
    start_round(state);
}

static bool step_player(GameState *state) {
    Player *p = &state->player;
    int next_x;
    int next_y;
    CellType target_cell;

    if (p->vx == 0 && p->vy == 0) {
        return false;
    }

    next_x = p->x + p->vx;
    next_y = p->y + p->vy;

    if (next_x < PLAYFIELD_MIN_X) next_x = PLAYFIELD_MIN_X;
    if (next_x > PLAYFIELD_MAX_X) next_x = PLAYFIELD_MAX_X;
    if (next_y < PLAYFIELD_MIN_Y) next_y = PLAYFIELD_MIN_Y;
    if (next_y > PLAYFIELD_MAX_Y) next_y = PLAYFIELD_MAX_Y;

    if (next_x == p->x && next_y == p->y) {
        return false;
    }

    target_cell = grid[next_y][next_x];
    if (target_cell == CELL_TRAIL) {
        state->game_over = true;
        return true;
    }

    if (p->drawing_trail) {
        grid[p->y][p->x] = CELL_TRAIL;
        put_char_xy(p->x, p->y, cell_glyph(CELL_TRAIL));
    } else {
        put_char_xy(p->x, p->y, cell_glyph(grid[p->y][p->x]));
    }

    p->x = next_x;
    p->y = next_y;

    if (!is_safe_cell(target_cell)) {
        p->drawing_trail = true;
    } else if (p->drawing_trail) {
        p->drawing_trail = false;
        capture_territory(state);
    }

    if (!is_round_over(state)) {
        put_char_xy(p->x, p->y, PLAYER_GLYPH);
    }
    return true;
}

static bool enemy_blocked_at(int x, int y) {
    if (x < PLAYFIELD_MIN_X || x > PLAYFIELD_MAX_X ||
        y < PLAYFIELD_MIN_Y || y > PLAYFIELD_MAX_Y) {
        return true;
    }
    return grid[y][x] == CELL_CLAIMED;
}

static void step_enemies(GameState *state) {
    int i;
    Enemy *e;
    int nx, ny;

    for (i = 0; i < MAX_ENEMIES; ++i) {
        e = &state->enemies[i];
        put_char_xy(e->x, e->y, cell_glyph(grid[e->y][e->x]));

        nx = e->x + e->vx;
        if (enemy_blocked_at(nx, e->y)) {
            e->vx = -e->vx;
            nx = e->x + e->vx;
        }
        if (!enemy_blocked_at(nx, e->y)) {
            e->x = nx;
        }

        ny = e->y + e->vy;
        if (enemy_blocked_at(e->x, ny)) {
            e->vy = -e->vy;
            ny = e->y + e->vy;
        }
        if (!enemy_blocked_at(e->x, ny)) {
            e->y = ny;
        }

        if (grid[e->y][e->x] == CELL_TRAIL ||
            (e->x == state->player.x && e->y == state->player.y)) {
            state->game_over = true;
        }

        put_char_xy(e->x, e->y, ENEMY_GLYPH);
    }
}

static void update_game(GameState *state) {
    clock_t now = clock();
    bool moved = false;
    bool enemy_moved = false;

    if (is_round_over(state)) {
        return;
    }

    if (now - state->last_step >= STEP_DELAY) {
        state->last_step = now;
        moved = step_player(state);
    }

    if (!is_round_over(state) && (now - state->last_enemy_step >= ENEMY_STEP_DELAY)) {
        state->last_enemy_step = now;
        step_enemies(state);
        enemy_moved = true;
    }

    if (moved || enemy_moved || is_round_over(state)) {
        draw_hud(state);
    }
}

static void shutdown_game(void) {
    clrscr();
}

int main(void) {
    GameState game;

    init_game(&game);
    while (!game.quit) {
        handle_input(&game);
        update_game(&game);
    }
    shutdown_game();
    return 0;
}