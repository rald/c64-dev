#include <stdint.h>
#include <stdbool.h>

// VIC-II & CIA1 Hardware Registers
#define SCREEN      ((uint8_t*)0x0400)
#define COLOR       ((uint8_t*)0xD800)
#define BORDER      (*(volatile uint8_t*)0xD020)
#define BG_COLOR    (*(volatile uint8_t*)0xD021)
#define RASTER      (*(volatile uint8_t*)0xD012)

#define CIA1_PRA    (*(volatile uint8_t*)0xDC00)
#define CIA1_PRB    (*(volatile uint8_t*)0xDC01)
#define CIA1_DDRA   (*(volatile uint8_t*)0xDC02)
#define CIA1_DDRB   (*(volatile uint8_t*)0xDC03)
#define TIMER_A_LO  (*(volatile uint8_t*)0xDC04)

// SID Registers ($D400 - $D418)
#define SID_V1_FREQLO (*(volatile uint8_t*)0xD400)
#define SID_V1_FREQHI (*(volatile uint8_t*)0xD401)
#define SID_V1_CTRL   (*(volatile uint8_t*)0xD404)
#define SID_V1_AD     (*(volatile uint8_t*)0xD405)
#define SID_V1_SR     (*(volatile uint8_t*)0xD406)

#define SID_V2_FREQLO (*(volatile uint8_t*)0xD407)
#define SID_V2_FREQHI (*(volatile uint8_t*)0xD408)
#define SID_V2_CTRL   (*(volatile uint8_t*)0xD40B)
#define SID_V2_AD     (*(volatile uint8_t*)0xD40C)
#define SID_V2_SR     (*(volatile uint8_t*)0xD40D)

#define SID_VOL       (*(volatile uint8_t*)0xD418)

// SID Waveforms & Gate
#define WAVE_TRIANGLE 0x10
#define WAVE_SAWTOOTH 0x20
#define WAVE_PULSE    0x40
#define WAVE_NOISE    0x80
#define GATE_ON       0x01

// Playfield & Screen Constants
#define SCREEN_COLS 40
#define SCREEN_ROWS 25
#define SCREEN_SIZE 1000
#define W 10
#define H 20
#define OFFSET_X 15
#define OFFSET_Y 2

// PETSCII Screen Codes
#define CH_EMPTY 32
#define CH_BLOCK 160
#define CH_WALL  102

// Tetromino Shapes (7 pieces x 4 rotations x 4x4 bitmasks)
static const uint16_t PIECES[7][4] = {
    { 0x0F00, 0x2222, 0x00F0, 0x4444 }, // I
    { 0x8E00, 0x6440, 0x0E20, 0x44C0 }, // J
    { 0x2E00, 0x4460, 0x0E80, 0xC440 }, // L
    { 0x6600, 0x6600, 0x6600, 0x6600 }, // O
    { 0x6C00, 0x4620, 0x06C0, 0x8C40 }, // S
    { 0x4E00, 0x4640, 0x0E40, 0x4C40 }, // T
    { 0xC600, 0x2640, 0x0C60, 0x4C80 }  // Z
};

// Piece Colors (0 = empty/black, 1..7 = tetromino colors)
static const uint8_t PIECE_COLORS[8] = {
    0, 3, 6, 8, 7, 5, 4, 2
};

enum {
    SFX_NONE = 0,
    SFX_MOVE,
    SFX_ROTATE,
    SFX_LOCK,
    SFX_LINE,
    SFX_GAMEOVER
};

enum {
    KEY_LEFT  = 1 << 0, // A
    KEY_RIGHT = 1 << 1, // D
    KEY_DOWN  = 1 << 2, // S
    KEY_ROT   = 1 << 3  // W or Space
};

// Board & Piece State
static uint8_t board[H][W];
static int8_t cur_x, cur_y;
static uint8_t cur_type, cur_rot;
static uint16_t score = 0;
static uint16_t rng_state = 0xACE1;

// Offscreen Playfield Composition & Dirty Screen Buffers
static uint8_t comp_ch[H][W];
static uint8_t comp_col[H][W];
static uint8_t last_ch[SCREEN_SIZE];
static uint8_t last_col[SCREEN_SIZE];

// Audio State
static uint8_t sfx_active = SFX_NONE;
static uint8_t sfx_timer  = 0;
static uint16_t sfx_freq  = 0;
static int16_t sfx_slide  = 0;
static uint8_t sfx_wave   = WAVE_TRIANGLE;
static uint8_t nfx_timer  = 0;

// --- Keyboard ---

static void kbd_init(void) {
    CIA1_DDRA = 0xFF;
    CIA1_DDRB = 0x00;
    CIA1_PRA  = 0xFF;
}

static uint8_t key_poll(void) {
    uint8_t keys = 0;

    // Row 1: W (bit 1), A (bit 2), S (bit 5)
    CIA1_PRA = 0xFD;
    uint8_t r1 = ~CIA1_PRB;
    if (r1 & 0x04) keys |= KEY_LEFT;
    if (r1 & 0x20) keys |= KEY_DOWN;
    if (r1 & 0x02) keys |= KEY_ROT;

    // Row 2: D (bit 2)
    CIA1_PRA = 0xFB;
    uint8_t r2 = ~CIA1_PRB;
    if (r2 & 0x04) keys |= KEY_RIGHT;

    // Row 7: Space (bit 4)
    CIA1_PRA = 0x7F;
    uint8_t r7 = ~CIA1_PRB;
    if (r7 & 0x10) keys |= KEY_ROT;

    CIA1_PRA = 0xFF;
    return keys;
}

// --- SID Sound ---

static void sid_init(void) {
    for (uint8_t r = 0; r <= 24; r++) {
        (*(volatile uint8_t*)(0xD400 + r)) = 0;
    }
    SID_VOL = 15;
}

static void sid_set_v1_freq(uint16_t f) {
    SID_V1_FREQLO = (uint8_t)(f & 0xFF);
    SID_V1_FREQHI = (uint8_t)(f >> 8);
}

static void sfx_play(uint8_t id) {
    sfx_active = id;
    switch (id) {
        case SFX_MOVE:
            sfx_timer = 2;  sfx_freq = 0x0800; sfx_slide =  0x0180; sfx_wave = WAVE_TRIANGLE;
            SID_V1_AD = 0x00; SID_V1_SR = 0x02;
            break;
        case SFX_ROTATE:
            sfx_timer = 4;  sfx_freq = 0x0C00; sfx_slide =  0x0280; sfx_wave = WAVE_PULSE;
            SID_V1_AD = 0x00; SID_V1_SR = 0x03;
            break;
        case SFX_LOCK:
            sfx_timer = 4;  sfx_freq = 0x0500; sfx_slide = -0x00B0; sfx_wave = WAVE_TRIANGLE;
            SID_V1_AD = 0x00; SID_V1_SR = 0x03;
            nfx_timer     = 3;
            SID_V2_FREQLO = 0x00;
            SID_V2_FREQHI = 0x18;
            SID_V2_AD     = 0x00;
            SID_V2_SR     = 0x02;
            SID_V2_CTRL   = WAVE_NOISE | GATE_ON;
            break;
        case SFX_LINE:
            sfx_timer = 14; sfx_freq = 0x1000; sfx_slide =  0x0140; sfx_wave = WAVE_SAWTOOTH;
            SID_V1_AD = 0x00; SID_V1_SR = 0x06;
            break;
        case SFX_GAMEOVER:
            sfx_timer = 28; sfx_freq = 0x1800; sfx_slide = -0x0070; sfx_wave = WAVE_SAWTOOTH;
            SID_V1_AD = 0x00; SID_V1_SR = 0x08;
            break;
        default:
            return;
    }
    sid_set_v1_freq(sfx_freq);
    SID_V1_CTRL = sfx_wave | GATE_ON;
}

static void sfx_tick(void) {
    if (nfx_timer > 0 && --nfx_timer == 0) {
        SID_V2_CTRL &= ~GATE_ON;
    }
    if (sfx_active == SFX_NONE) return;

    if (sfx_timer > 0) {
        sfx_timer--;
        int32_t next_freq = (int32_t)sfx_freq + sfx_slide;
        if (sfx_active == SFX_LINE && (sfx_timer & 3) == 0) {
            next_freq += 0x0400;
        }
        if (next_freq < 0x0100) next_freq = 0x0100;
        if (next_freq > 0x7FFF) next_freq = 0x7FFF;
        sfx_freq = (uint16_t)next_freq;
        sid_set_v1_freq(sfx_freq);
    } else {
        SID_V1_CTRL &= ~GATE_ON;
        sfx_active = SFX_NONE;
    }
}

// --- Video & Flicker-Free Rendering ---

static void wait_frame(void) {
    while (RASTER >= 250) {}
    while (RASTER < 250) {}
}

static inline void screen_put(uint8_t x, uint8_t y, uint8_t ch, uint8_t col) {
    uint16_t idx = (uint16_t)y * SCREEN_COLS + x;
    if (last_ch[idx] != ch || last_col[idx] != col) {
        SCREEN[idx]   = ch;
        COLOR[idx]    = col;
        last_ch[idx]  = ch;
        last_col[idx] = col;
    }
}

static void video_init(void) {
    BORDER   = 0;
    BG_COLOR = 0;

    for (uint16_t i = 0; i < SCREEN_SIZE; i++) {
        SCREEN[i]   = CH_EMPTY;
        COLOR[i]    = 1;
        last_ch[i]  = CH_EMPTY;
        last_col[i] = 1;
    }

    for (uint8_t y = 0; y < H; y++) {
        screen_put(OFFSET_X - 1, OFFSET_Y + y, CH_WALL, 12);
        screen_put(OFFSET_X + W, OFFSET_Y + y, CH_WALL, 12);
    }
    for (uint8_t x = 0; x < W + 2; x++) {
        screen_put(OFFSET_X - 1 + x, OFFSET_Y + H, CH_WALL, 12);
    }
}

static void compose_playfield(void) {
    for (uint8_t y = 0; y < H; y++) {
        for (uint8_t x = 0; x < W; x++) {
            uint8_t cell = board[y][x];
            comp_ch[y][x]  = cell ? CH_BLOCK : CH_EMPTY;
            comp_col[y][x] = PIECE_COLORS[cell];
        }
    }

    uint16_t mask = PIECES[cur_type][cur_rot];
    uint8_t col = PIECE_COLORS[cur_type + 1];
    for (uint8_t py = 0; py < 4; py++) {
        for (uint8_t px = 0; px < 4; px++) {
            if (mask & (0x8000 >> (py * 4 + px))) {
                int8_t bx = cur_x + px;
                int8_t by = cur_y + py;
                if (by >= 0 && by < H && bx >= 0 && bx < W) {
                    comp_ch[by][bx]  = CH_BLOCK;
                    comp_col[by][bx] = col;
                }
            }
        }
    }
}

static void render_frame(void) {
    compose_playfield();

    for (uint8_t y = 0; y < H; y++) {
        for (uint8_t x = 0; x < W; x++) {
            screen_put(OFFSET_X + x, OFFSET_Y + y, comp_ch[y][x], comp_col[y][x]);
        }
    }

    uint16_t s = score;
    for (int8_t i = 4; i >= 0; i--) {
        screen_put(2 + i, 2, 48 + (s % 10), 1);
        s /= 10;
    }
}

// --- Game Logic ---

static uint8_t rand7(void) {
    rng_state ^= TIMER_A_LO;
    uint16_t bit = ((rng_state >> 0) ^ (rng_state >> 2) ^ (rng_state >> 3) ^ (rng_state >> 5)) & 1;
    rng_state = (rng_state >> 1) | (bit << 15);
    return rng_state % 7;
}

static bool check_collision(int8_t nx, int8_t ny, uint8_t nrot) {
    uint16_t mask = PIECES[cur_type][nrot];
    for (uint8_t py = 0; py < 4; py++) {
        for (uint8_t px = 0; px < 4; px++) {
            if (mask & (0x8000 >> (py * 4 + px))) {
                int8_t bx = nx + px;
                int8_t by = ny + py;
                if (bx < 0 || bx >= W || by >= H) return true;
                if (by >= 0 && board[by][bx] != 0) return true;
            }
        }
    }
    return false;
}

static void lock_piece(void) {
    uint16_t mask = PIECES[cur_type][cur_rot];
    for (uint8_t py = 0; py < 4; py++) {
        for (uint8_t px = 0; px < 4; px++) {
            if (mask & (0x8000 >> (py * 4 + px))) {
                int8_t bx = cur_x + px;
                int8_t by = cur_y + py;
                if (by >= 0 && by < H && bx >= 0 && bx < W) {
                    board[by][bx] = cur_type + 1;
                }
            }
        }
    }
}

static uint8_t clear_lines(void) {
    uint8_t cleared = 0;
    for (int8_t y = H - 1; y >= 0; y--) {
        bool full = true;
        for (uint8_t x = 0; x < W; x++) {
            if (board[y][x] == 0) {
                full = false;
                break;
            }
        }
        if (full) {
            cleared++;
            score += 10;
            for (int8_t ty = y; ty > 0; ty--) {
                for (uint8_t x = 0; x < W; x++) {
                    board[ty][x] = board[ty - 1][x];
                }
            }
            for (uint8_t x = 0; x < W; x++) {
                board[0][x] = 0;
            }
            y++;
        }
    }
    return cleared;
}

static void spawn_piece(void) {
    cur_type = rand7();
    cur_rot  = 0;
    cur_x    = 3;
    cur_y    = 0;
}

static void reset_game(void) {
    for (uint8_t y = 0; y < H; y++) {
        for (uint8_t x = 0; x < W; x++) {
            board[y][x] = 0;
        }
    }
    score = 0;
    spawn_piece();
}

int main(void) {
    kbd_init();
    sid_init();
    video_init();
    reset_game();
    render_frame();

    uint8_t drop_timer = 0;
    uint8_t move_delay = 0;
    uint8_t prev_keys  = 0;

    while (1) {
        wait_frame();
        sfx_tick();

        uint8_t keys = key_poll();

        if (move_delay > 0) {
            move_delay--;
        } else {
            if (keys & KEY_LEFT) {
                if (!check_collision(cur_x - 1, cur_y, cur_rot)) {
                    cur_x--;
                    sfx_play(SFX_MOVE);
                }
                move_delay = 6;
            } else if (keys & KEY_RIGHT) {
                if (!check_collision(cur_x + 1, cur_y, cur_rot)) {
                    cur_x++;
                    sfx_play(SFX_MOVE);
                }
                move_delay = 6;
            }
        }

        if ((keys & KEY_ROT) && !(prev_keys & KEY_ROT)) {
            uint8_t next_rot = (cur_rot + 1) & 3;
            if (!check_collision(cur_x, cur_y, next_rot)) {
                cur_rot = next_rot;
                sfx_play(SFX_ROTATE);
            }
        }
        prev_keys = keys;

        uint8_t speed = (keys & KEY_DOWN) ? 2 : 25;
        if (++drop_timer >= speed) {
            drop_timer = 0;
            if (!check_collision(cur_x, cur_y + 1, cur_rot)) {
                cur_y++;
            } else {
                lock_piece();
                uint8_t lines = clear_lines();
                sfx_play(lines > 0 ? SFX_LINE : SFX_LOCK);

                spawn_piece();
                if (check_collision(cur_x, cur_y, cur_rot)) {
                    sfx_play(SFX_GAMEOVER);
                    reset_game();
                }
            }
        }

        render_frame();
    }

    return 0;
}