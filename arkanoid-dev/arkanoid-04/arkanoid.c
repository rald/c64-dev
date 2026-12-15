#include <c64/vic.h>
#include <c64/cia.h>
#include <c64/sid.h>
#include <c64/types.h>
#include <string.h>

#define SCREEN ((char *)0x0400)
#define COLOR  ((char *)0xd800)

// Playfield in character cells (centered: cols 10..29)
#define FIELD_X       10
#define FIELD_W       20
#define PADDLE_ROW    22

// Sprite playfield pixel boundaries
#define PLAY_MIN_X    (24 + FIELD_X * 8)
#define PLAY_MAX_X    (24 + (FIELD_X + FIELD_W) * 8)
#define PLAY_MIN_Y    (50 + 8)
#define PLAY_BOTTOM_Y (50 + 24 * 8)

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

// Sprite block #128 -> 128 * 64 = $2000
#define SPR_PADDLE_PTR 128
#define SPR_BALL_PTR   129
#define SPR_PADDLE_MEM ((char *)(SPR_PADDLE_PTR * 64))
#define SPR_BALL_MEM   ((char *)(SPR_BALL_PTR * 64))

// SID voice control register bitmasks
#define CTRL_GATE  0x01
#define CTRL_TRI   0x10
#define CTRL_SAW   0x20
#define CTRL_PULSE 0x40

// C64 PAL SID frequency table values (approx.)
#define NOTE_E3    0x0b73
#define NOTE_F3    0x0c24
#define NOTE_FS3   0x0ce0
#define NOTE_G3    0x0da8
#define NOTE_C4    0x123e
#define NOTE_E4    0x1706
#define NOTE_G4    0x1b50
#define NOTE_C5    0x247c

#define MAX_MUSIC_NOTES 6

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

int paddle_x;
int ball_x, ball_y;
int ball_dx, ball_dy;
int score;
int lives;
int bricks_left;
char bricks[BRICK_ROWS][BRICK_COLS];

// Non-blocking sound effect timers
int sfx_paddle_frames;
int sfx_brick_frames;
int sfx_lose_frames;
int lose_freq;

// End-screen music sequencer state
int music_freqs[MAX_MUSIC_NOTES];
int music_frames[MAX_MUSIC_NOTES];
int music_count;
int music_index;
int music_timer;
int music_active;
char music_wave;

const char row_colors[BRICK_ROWS] = {
    VCOL_RED, VCOL_ORANGE, VCOL_YELLOW, VCOL_GREEN, VCOL_LT_BLUE
};

void plot(int x, int y, char ch, char col) {
    int offset = y * 40 + x;
    SCREEN[offset] = ch;
    COLOR[offset] = col;
}

void init_sid(void) {
    sid.ffreq = 0;
    sid.resfilt = 0;
    sid.fmodevol = 0x0f; // Master volume = 15

    // Voice 0 (paddle): pulse wave blip
    sid.voices[0].freq = 0x1800;
    sid.voices[0].pwm = 0x0800;
    sid.voices[0].attdec = 0x00;
    sid.voices[0].susrel = 0x65;
    sid.voices[0].ctrl = 0;

    // Voice 1 (brick): triangle wave pop
    sid.voices[1].freq = 0x2000;
    sid.voices[1].attdec = 0x00;
    sid.voices[1].susrel = 0x76;
    sid.voices[1].ctrl = 0;

    // Voice 2 (lose life & end music): sawtooth / triangle
    sid.voices[2].freq = 0x1a00;
    sid.voices[2].attdec = 0x00;
    sid.voices[2].susrel = 0x88;
    sid.voices[2].ctrl = 0;
}

void sfx_paddle_hit(void) {
    sid.voices[0].ctrl = CTRL_PULSE;
    sid.voices[0].freq = 0x1c00;
    sid.voices[0].ctrl = CTRL_PULSE | CTRL_GATE;
    sfx_paddle_frames = 8;
}

void sfx_brick_hit(int row) {
    sid.voices[1].ctrl = CTRL_TRI;
    sid.voices[1].freq = 0x2800 - row * 0x0300;
    sid.voices[1].ctrl = CTRL_TRI | CTRL_GATE;
    sfx_brick_frames = 10;
}

void sfx_lose_life(void) {
    lose_freq = 0x1b00;
    sid.voices[2].ctrl = CTRL_SAW;
    sid.voices[2].freq = lose_freq;
    sid.voices[2].ctrl = CTRL_SAW | CTRL_GATE;
    sfx_lose_frames = 45;
}

void sfx_tick(void) {
    if (sfx_paddle_frames > 0) {
        sfx_paddle_frames--;
        if (sfx_paddle_frames == 0) {
            sid.voices[0].ctrl = CTRL_PULSE;
        }
    }

    if (sfx_brick_frames > 0) {
        sfx_brick_frames--;
        if (sfx_brick_frames == 0) {
            sid.voices[1].ctrl = CTRL_TRI;
        }
    }

    if (sfx_lose_frames > 0) {
        sfx_lose_frames--;
        lose_freq -= 0x40;
        if (lose_freq < 0x0200) lose_freq = 0x0200;
        sid.voices[2].freq = lose_freq;
        if (sfx_lose_frames == 0) {
            sid.voices[2].ctrl = CTRL_SAW;
        }
    }
}

void start_note(int idx) {
    int f = music_freqs[idx];
    music_timer = music_frames[idx];
    sid.voices[2].ctrl = music_wave;
    sid.voices[2].freq = f;
    sid.voices[2].ctrl = music_wave | CTRL_GATE;
}

void play_win_music(void) {
    music_freqs[0] = NOTE_C4; music_frames[0] = 8;
    music_freqs[1] = NOTE_E4; music_frames[1] = 8;
    music_freqs[2] = NOTE_G4; music_frames[2] = 8;
    music_freqs[3] = NOTE_C5; music_frames[3] = 22;
    music_count = 4;
    music_index = 0;
    music_wave = CTRL_TRI;
    music_active = 1;
    sid.voices[2].attdec = 0x00;
    sid.voices[2].susrel = 0x96;
    start_note(0);
}

void play_gameover_music(void) {
    music_freqs[0] = NOTE_G3;  music_frames[0] = 10;
    music_freqs[1] = NOTE_FS3; music_frames[1] = 10;
    music_freqs[2] = NOTE_F3;  music_frames[2] = 10;
    music_freqs[3] = NOTE_E3;  music_frames[3] = 26;
    music_count = 4;
    music_index = 0;
    music_wave = CTRL_SAW;
    music_active = 1;
    sid.voices[2].attdec = 0x00;
    sid.voices[2].susrel = 0x87;
    start_note(0);
}

void music_tick(void) {
    if (!music_active) return;

    if (music_timer > 0) {
        music_timer--;
        if (music_timer == 2) {
            // Brief gate release between notes for clear articulation
            sid.voices[2].ctrl = music_wave;
        }
        if (music_timer == 0) {
            music_index++;
            if (music_index < music_count) {
                start_note(music_index);
            } else {
                sid.voices[2].ctrl = music_wave;
                music_active = 0;
            }
        }
    }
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

    SCREEN[1016 + 0] = SPR_PADDLE_PTR;
    SCREEN[1016 + 1] = SPR_BALL_PTR;

    vic.spr_color[0] = VCOL_CYAN;
    vic.spr_color[1] = VCOL_WHITE;

    vic.spr_expand_x = 0x01;
    vic.spr_expand_y = 0x00;
    vic.spr_priority = 0x00;
    vic.spr_multi    = 0x00;
    vic.spr_enable   = 0x03;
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
    sfx_paddle_frames = 0;
    sfx_brick_frames = 0;
    sfx_lose_frames = 0;
    music_active = 0;

    init_sid();
    draw_arena();
    init_bricks();
    init_sprites();
    reset_ball();
    update_hud();

    while (lives > 0 && bricks_left > 0) {
        wait_vblank();
        sfx_tick();

        char joy = read_joy2();
        if ((joy & 0x04) && paddle_x > PLAY_MIN_X) {
            paddle_x--;
        }
        if ((joy & 0x08) && paddle_x < (PLAY_MAX_X - 48)) {
            paddle_x++;
        }

        int next_x = ball_x + ball_dx * 2;
        int next_y = ball_y + ball_dy;

        if (next_x < PLAY_MIN_X) {
            next_x = PLAY_MIN_X;
            ball_dx = 1;
            sfx_paddle_hit();
        } else if (next_x + BALL_SPR_W > PLAY_MAX_X) {
            next_x = PLAY_MAX_X - BALL_SPR_W;
            ball_dx = -1;
            sfx_paddle_hit();
        }

        if (next_y < PLAY_MIN_Y) {
            next_y = PLAY_MIN_Y;
            ball_dy = 1;
            sfx_paddle_hit();
        }

        if (ball_dy > 0 &&
            next_y + BALL_SPR_H >= PADDLE_SPR_Y &&
            next_y + BALL_SPR_H <= PADDLE_SPR_Y + 6 &&
            next_x + BALL_SPR_W >= paddle_x &&
            next_x <= paddle_x + 48) {
            ball_dy = -1;
            next_y = PADDLE_SPR_Y - BALL_SPR_H;
            if (next_x < paddle_x + 12) ball_dx = -1;
            else if (next_x > paddle_x + 28) ball_dx = 1;
            sfx_paddle_hit();
        }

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
                sfx_brick_hit(r);
            }
        }

        ball_x = next_x;
        ball_y = next_y;

        set_sprite_pos(0, paddle_x, PADDLE_SPR_Y);
        set_sprite_pos(1, ball_x, ball_y);

        if (ball_y >= PLAY_BOTTOM_Y) {
            lives--;
            update_hud();
            sfx_lose_life();
            if (lives > 0) {
                reset_ball();
            }
        }
    }

    // Let any active lose-life sweep finish before starting end-screen music
    while (sfx_lose_frames > 0) {
        wait_vblank();
        sfx_tick();
    }

    vic.spr_enable = 0x00;

    int won = (bricks_left == 0);
    const char *msg = won ? "YOU WIN!" : "GAME OVER";
    int len = won ? 8 : 9;
    for (int i = 0; i < len; i++) {
        plot(FIELD_X + 6 + i, 12, msg[i] & 0x3f, VCOL_YELLOW);
    }

    if (won) {
        play_win_music();
    } else {
        play_gameover_music();
    }

    while (1) {
        wait_vblank();
        music_tick();
    }
    return 0;
}