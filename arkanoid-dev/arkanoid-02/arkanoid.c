#include <c64/vic.h>
#include <c64/cia.h>
#include <c64/types.h>
#include <string.h>

#define SCREEN ((char *)0x0400)
#define COLOR  ((char *)0xd800)

// Playfield in character cells (centered: cols 10..29)
#define FIELD_X       10
#define FIELD_W       20
#define PADDLE_ROW    22

// Pixel boundaries for playfield (sprite coordinates)
// Screen col X starts at sprite X = 24 + X * 8
// Screen row Y starts at sprite Y = 50 + Y * 8
#define PLAY_MIN_X    (24 + FIELD_X * 8)
#define PLAY_MAX_X    (24 + (FIELD_X + FIELD_W) * 8)
#define PLAY_MIN_Y    (50 + 8)       // Just below top wall (row 0)
#define PLAY_BOTTOM_Y (50 + 24 * 8)  // Bottom of screen

#define PADDLE_SPR_W  32            // 32 px wide (24 px base + X-expand)
#define PADDLE_SPR_Y  (50 + PADDLE_ROW * 8)
#define BALL_SPR_W    8
#define BALL_SPR_H    8

#define BRICK_ROWS    5
#define BRICK_COLS    10
#define BRICK_W       2
#define BRICK_START_Y 3

#define CHAR_SPACE    32
#define CHAR_WALL     102
#define CHAR_BRICK    160

// Sprite block #128 -> 128 * 64 = $2000 (safe in default VIC bank 0)
#define SPR_PADDLE_PTR 128
#define SPR_BALL_PTR   129
#define SPR_PADDLE_MEM ((char *)(SPR_PADDLE_PTR * 64))
#define SPR_BALL_MEM   ((char *)(SPR_BALL_PTR * 64))

// 24x21 paddle shape (top 6 rows solid, rest transparent)
const char paddle_shape[64] = {
    0xff, 0xff, 0xff,
    0xff, 0xff, 0xff,
    0xff, 0xff, 0xff,
    0xff, 0xff, 0xff,
    0xff, 0xff, 0xff,
    0xff, 0xff, 0xff,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0
};

// 24x21 ball shape (8x8 rounded block in top-left of sprite)
const char ball_shape[64] = {
    0x3c, 0x00, 0x00,
    0x7e, 0x00, 0x00,
    0xff, 0x00, 0x00,
    0xff, 0x00, 0x00,
    0xff, 0x00, 0x00,
    0xff, 0x00, 0x00,
    0x7e, 0x00, 0x00,
    0x3c, 0x00, 0x00,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,  0, 0, 0,
    0, 0, 0,  0, 0, 0,
    0
};

int paddle_x;   // Sprite X coordinate
int ball_x, ball_y; // Top-left pixel of 8x8 ball in sprite coordinates
int ball_dx, ball_dy;
int score;
int lives;
int bricks_left;
char bricks[BRICK_ROWS][BRICK_COLS];

const char row_colors[BRICK_ROWS] = {
    VCOL_RED, VCOL_ORANGE, VCOL_YELLOW, VCOL_GREEN, VCOL_LT_BLUE
};

void plot(int x, int y, char ch, char col) {
    int offset = y * 40 + x;
    SCREEN[offset] = ch;
    COLOR[offset] = col;
}

void set_sprite_pos(char spr, int x, int y) {
    vic.spr_pos[spr].x = (char)(x & 0xff);
    vic.spr_pos[spr].y = (char)y;
    if (x >= 256) {
        vic.spr_msbx |= (char)(1 << spr);
    } else {
        vic.spr_msbx &= (char)~(1 << spr);
    }
}

void init_sprites(void) {
    memcpy(SPR_PADDLE_MEM, paddle_shape, 64);
    memcpy(SPR_BALL_MEM, ball_shape, 64);

    // Sprite data pointers live at $07F8..$07FF (SCREEN + 1016..1023)
    SCREEN[1016 + 0] = SPR_PADDLE_PTR;
    SCREEN[1016 + 1] = SPR_BALL_PTR;

    vic.spr_color[0] = VCOL_CYAN;
    vic.spr_color[1] = VCOL_WHITE;

    // Stretch paddle horizontally (24px -> 48px)
    vic.spr_expand_x = 0x01;
    vic.spr_expand_y = 0x00;
    vic.spr_priority = 0x00;
    vic.spr_multi    = 0x00;
    vic.spr_enable   = 0x03; // Enable sprites 0 and 1
}

void draw_arena(void) {
    memset(SCREEN, CHAR_SPACE, 1000);
    memset(COLOR, VCOL_WHITE, 1000);

    for (int y = 0; y < 25; y++) {
        plot(FIELD_X - 1, y, CHAR_WALL, VCOL_MED_GREY);
        plot(FIELD_X + FIELD_W, y, CHAR_WALL, VCOL_MED_GREY);
    }
    for (int x = FIELD_X - 1; x <= FIELD_X + FIELD_W; x++) {
        plot(x, 0, CHAR_WALL, VCOL_MED_GREY);
    }

    const char *lbl_score = "SCORE";
    const char *lbl_lives = "LIVES";
    for (int i = 0; i < 5; i++) {
        plot(2 + i, 3, lbl_score[i] & 0x3f, VCOL_LT_GREY);
        plot(2 + i, 7, lbl_lives[i] & 0x3f, VCOL_LT_GREY);
    }
}

void update_hud(void) {
    int s = score;
    for (int i = 3; i >= 0; i--) {
        plot(2 + i, 4, '0' + (s % 10), VCOL_WHITE);
        s /= 10;
    }
    plot(4, 8, '0' + lives, VCOL_WHITE);
}

void init_bricks(void) {
    bricks_left = BRICK_ROWS * BRICK_COLS;
    for (int r = 0; r < BRICK_ROWS; r++) {
        for (int c = 0; c < BRICK_COLS; c++) {
            bricks[r][c] = 1;
            int bx = FIELD_X + c * BRICK_W;
            int by = BRICK_START_Y + r;
            plot(bx, by, CHAR_BRICK, row_colors[r]);
            plot(bx + 1, by, CHAR_BRICK, row_colors[r]);
        }
    }
}

void reset_ball(void) {
    paddle_x = PLAY_MIN_X + (FIELD_W * 8) / 2 - 24;
    ball_x = paddle_x + 20;
    ball_y = PADDLE_SPR_Y - BALL_SPR_H;
    ball_dx = 1;
    ball_dy = -1;
    set_sprite_pos(0, paddle_x, PADDLE_SPR_Y);
    set_sprite_pos(1, ball_x, ball_y);
}

char read_joy2(void) {
    return ~cia1.pra;
}

void wait_vblank(void) {
    while (vic.raster != 250) {}
    while (vic.raster == 250) {}
}

int main(void) {
    vic.color_border = VCOL_BLACK;
    vic.color_back = VCOL_BLACK;

    score = 0;
    lives = 3;

    draw_arena();
    init_bricks();
    init_sprites();
    reset_ball();
    update_hud();

    while (lives > 0 && bricks_left > 0) {
        wait_vblank();

        // Smooth 1-pixel paddle movement every frame
        char joy = read_joy2();
        if ((joy & 0x04) && paddle_x > PLAY_MIN_X) {
            paddle_x--;
        }
        if ((joy & 0x08) && paddle_x < (PLAY_MAX_X - 48)) {
            paddle_x++;
        }

        // Smooth pixel ball movement (2 px horizontal, 1 px vertical per frame)
        int next_x = ball_x + ball_dx * 2;
        int next_y = ball_y + ball_dy;

        // Left / right playfield walls
        if (next_x < PLAY_MIN_X) {
            next_x = PLAY_MIN_X;
            ball_dx = 1;
        } else if (next_x + BALL_SPR_W > PLAY_MAX_X) {
            next_x = PLAY_MAX_X - BALL_SPR_W;
            ball_dx = -1;
        }

        // Top wall
        if (next_y < PLAY_MIN_Y) {
            next_y = PLAY_MIN_Y;
            ball_dy = 1;
        }

        // Paddle collision (sprite 0 is 48 px wide when X-expanded)
        if (ball_dy > 0 &&
            next_y + BALL_SPR_H >= PADDLE_SPR_Y &&
            next_y + BALL_SPR_H <= PADDLE_SPR_Y + 6 &&
            next_x + BALL_SPR_W >= paddle_x &&
            next_x <= paddle_x + 48) {
            ball_dy = -1;
            next_y = PADDLE_SPR_Y - BALL_SPR_H;
            if (next_x < paddle_x + 12) ball_dx = -1;
            else if (next_x > paddle_x + 28) ball_dx = 1;
        }

        // Convert ball center in sprite coords to character cell coords
        int cell_x = ((next_x + BALL_SPR_W / 2) - 24) / 8;
        int cell_y = ((next_y + BALL_SPR_H / 2) - 50) / 8;

        if (cell_y >= BRICK_START_Y && cell_y < BRICK_START_Y + BRICK_ROWS) {
            int r = cell_y - BRICK_START_Y;
            int c = (cell_x - FIELD_X) / BRICK_W;
            if (c >= 0 && c < BRICK_COLS && bricks[r][c]) {
                bricks[r][c] = 0;
                bricks_left--;
                score += 10;
                update_hud();

                int bx = FIELD_X + c * BRICK_W;
                plot(bx, cell_y, CHAR_SPACE, VCOL_BLACK);
                plot(bx + 1, cell_y, CHAR_SPACE, VCOL_BLACK);

                ball_dy = -ball_dy;
            }
        }

        ball_x = next_x;
        ball_y = next_y;

        set_sprite_pos(0, paddle_x, PADDLE_SPR_Y);
        set_sprite_pos(1, ball_x, ball_y);

        // Missed ball check
        if (ball_y >= PLAY_BOTTOM_Y) {
            lives--;
            update_hud();
            if (lives > 0) {
                reset_ball();
            }
        }
    }

    vic.spr_enable = 0x00;

    const char *msg = (bricks_left == 0) ? "YOU WIN!" : "GAME OVER";
    int len = (bricks_left == 0) ? 8 : 9;
    for (int i = 0; i < len; i++) {
        plot(FIELD_X + 6 + i, 12, msg[i] & 0x3f, VCOL_YELLOW);
    }

    while (1) {}
    return 0;
}