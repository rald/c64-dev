#include <c64/vic.h>
#include <c64/cia.h>
#include <c64/types.h>
#include <string.h>

// Screen and Color RAM pointers
#define SCREEN ((char *)0x0400)
#define COLOR  ((char *)0xd800)

// Playfield dimensions (centered in the 40x25 screen)
#define FIELD_X      10
#define FIELD_W      20
#define FIELD_H      24
#define PADDLE_Y     22
#define PADDLE_W     4

// Brick grid layout
#define BRICK_ROWS   5
#define BRICK_COLS   10
#define BRICK_W      2
#define BRICK_START_Y 3

// PETSCII characters (screen codes)
#define CHAR_SPACE   32
#define CHAR_WALL    102  // Checkerboard block
#define CHAR_BALL    81   // Solid circle
#define CHAR_PADDLE  160  // Inverted space (solid block)
#define CHAR_BRICK_L 160  // Solid block
#define CHAR_BRICK_R 160  // Solid block

// Game state
int paddle_x;
int ball_x, ball_y;
int ball_dx, ball_dy;
int score;
int lives;
int bricks_left;
char bricks[BRICK_ROWS][BRICK_COLS];

// Brick row colors
const char row_colors[BRICK_ROWS] = {
    VCOL_RED, VCOL_ORANGE, VCOL_YELLOW, VCOL_GREEN, VCOL_LT_BLUE
};

// Direct screen plotting helper
void plot(int x, int y, char ch, char col) {
    int offset = y * 40 + x;
    SCREEN[offset] = ch;
    COLOR[offset] = col;
}

// Draw static walls and UI labels
void draw_arena(void) {
    memset(SCREEN, CHAR_SPACE, 1000);
    memset(COLOR, VCOL_WHITE, 1000);

    // Side walls
    for (int y = 0; y < 25; y++) {
        plot(FIELD_X - 1, y, CHAR_WALL, VCOL_MED_GREY);
        plot(FIELD_X + FIELD_W, y, CHAR_WALL, VCOL_MED_GREY);
    }

    // Top wall
    for (int x = FIELD_X - 1; x <= FIELD_X + FIELD_W; x++) {
        plot(x, 0, CHAR_WALL, VCOL_MED_GREY);
    }

    // Minimalist HUD on the left
    const char *lbl_score = "SCORE";
    const char *lbl_lives = "LIVES";
    for (int i = 0; i < 5; i++) {
        plot(2 + i, 3, lbl_score[i] & 0x3f, VCOL_LT_GREY);
        plot(2 + i, 7, lbl_lives[i] & 0x3f, VCOL_LT_GREY);
    }
}

void update_hud(void) {
    // Print 4-digit score
    int s = score;
    for (int i = 3; i >= 0; i--) {
        plot(2 + i, 4, '0' + (s % 10), VCOL_WHITE);
        s /= 10;
    }
    // Print lives
    plot(4, 8, '0' + lives, VCOL_WHITE);
}

void draw_paddle(char ch, char col) {
    for (int i = 0; i < PADDLE_W; i++) {
        plot(paddle_x + i, PADDLE_Y, ch, col);
    }
}

void init_bricks(void) {
    bricks_left = BRICK_ROWS * BRICK_COLS;
    for (int r = 0; r < BRICK_ROWS; r++) {
        for (int c = 0; c < BRICK_COLS; c++) {
            bricks[r][c] = 1;
            int bx = FIELD_X + c * BRICK_W;
            int by = BRICK_START_Y + r;
            plot(bx, by, CHAR_BRICK_L, row_colors[r]);
            plot(bx + 1, by, CHAR_BRICK_R, row_colors[r]);
        }
    }
}

void reset_ball(void) {
    paddle_x = FIELD_X + (FIELD_W / 2) - (PADDLE_W / 2);
    ball_x = paddle_x + 1;
    ball_y = PADDLE_Y - 1;
    ball_dx = 1;
    ball_dy = -1;
}

// Read Joystick in Port 2 (CIA1 PRA: 0xDC00)
// Also works with VICE keyboard joystick emulation
char read_joy2(void) {
    return ~cia1.pra;
}

// Wait for vertical blank to lock speed to ~50/60 FPS
void wait_vblank(void) {
    while (vic.raster != 250) {}
    while (vic.raster == 250) {}
}

int main(void) {
    // Setup black border and background
    vic.color_border = VCOL_BLACK;
    vic.color_back = VCOL_BLACK;

    score = 0;
    lives = 3;

    draw_arena();
    init_bricks();
    reset_ball();
    update_hud();

    int frame_counter = 0;

    while (lives > 0 && bricks_left > 0) {
        wait_vblank();
        frame_counter++;

        // Erase old paddle & ball
        draw_paddle(CHAR_SPACE, VCOL_BLACK);
        plot(ball_x, ball_y, CHAR_SPACE, VCOL_BLACK);

        // Move Paddle every 2 frames for smooth control
        if ((frame_counter & 1) == 0) {
            char joy = read_joy2();
            if ((joy & 0x04) && paddle_x > FIELD_X) {
                paddle_x--;
            }
            if ((joy & 0x08) && paddle_x < (FIELD_X + FIELD_W - PADDLE_W)) {
                paddle_x++;
            }
        }

        // Move Ball every 4 frames
        if ((frame_counter & 3) == 0) {
            int next_x = ball_x + ball_dx;
            int next_y = ball_y + ball_dy;

            // Wall collisions
            if (next_x < FIELD_X || next_x >= FIELD_X + FIELD_W) {
                ball_dx = -ball_dx;
                next_x = ball_x + ball_dx;
            }
            if (next_y <= 0) {
                ball_dy = -ball_dy;
                next_y = ball_y + ball_dy;
            }

            // Paddle collision
            if (next_y == PADDLE_Y && next_x >= paddle_x && next_x < paddle_x + PADDLE_W) {
                ball_dy = -1;
                // Add slight angle control based on hit position
                if (next_x == paddle_x) ball_dx = -1;
                else if (next_x == paddle_x + PADDLE_W - 1) ball_dx = 1;
                next_y = ball_y + ball_dy;
            }

            // Brick collision
            if (next_y >= BRICK_START_Y && next_y < BRICK_START_Y + BRICK_ROWS) {
                int r = next_y - BRICK_START_Y;
                int c = (next_x - FIELD_X) / BRICK_W;
                if (c >= 0 && c < BRICK_COLS && bricks[r][c]) {
                    bricks[r][c] = 0;
                    bricks_left--;
                    score += 10;
                    update_hud();

                    // Erase brick
                    int bx = FIELD_X + c * BRICK_W;
                    plot(bx, next_y, CHAR_SPACE, VCOL_BLACK);
                    plot(bx + 1, next_y, CHAR_SPACE, VCOL_BLACK);

                    ball_dy = -ball_dy;
                    next_y = ball_y + ball_dy;
                }
            }

            ball_x = next_x;
            ball_y = next_y;

            // Bottom out check
            if (ball_y >= 24) {
                lives--;
                update_hud();
                if (lives > 0) {
                    reset_ball();
                }
            }
        }

        // Draw new paddle & ball
        if (lives > 0) {
            draw_paddle(CHAR_PADDLE, VCOL_CYAN);
            plot(ball_x, ball_y, CHAR_BALL, VCOL_WHITE);
        }
    }

    // End Game Screen
    const char *msg = (bricks_left == 0) ? "YOU WIN!" : "GAME OVER";
    int len = (bricks_left == 0) ? 8 : 9;
    for (int i = 0; i < len; i++) {
        plot(FIELD_X + 6 + i, 12, msg[i] & 0x3f, VCOL_YELLOW);
    }

    // Hang safely
    while (1) {}
    return 0;
}