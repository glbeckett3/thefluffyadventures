#include "level1Game.h"
#include "drawSprites.h"
#include "spriteSheet.h"
#include "analogSound.h"

// Bee starting positions
static const int beeInitMapY[NUM_BEES] = {450, 390, 320, 240, 160,  80};
static const int beeInitX[NUM_BEES] = {60, 180, 80, 160, 50, 140};
static const int beeInitDir[NUM_BEES] = {1, -1, 1, -1, 1, -1};
static const int beeInitSpeed[NUM_BEES]= {3, 4, 3, 5, 4, 3};

void initBees(void) {
    for (int i = 0; i < NUM_BEES; i++) {
        bees[i].mapX = beeInitX[i] * 4;
        bees[i].mapY = beeInitMapY[i];
        bees[i].dir = beeInitDir[i];
        bees[i].speed = beeInitSpeed[i];
    }
    gusStunTimer = 0;
}

void updateBees(void) {
    for (int i = 0; i < NUM_BEES; i++) {
        bees[i].mapX += bees[i].dir * bees[i].speed;
        int maxMapX = (248 - BEE_W) * 4;
        if (bees[i].mapX < 8 * 4) {
            bees[i].mapX = 8 * 4;
            bees[i].dir  = 1;
        } else if (bees[i].mapX > maxMapX) {
            bees[i].mapX = maxMapX;
            bees[i].dir = -1;
        }
    }
}

// Palette modification: red-tint Gus sprite palette
void setGusPaletteRed(void) {
    for (int i = 0; i < 16; i++) {
        unsigned short col = spriteSheetPal[i];
        unsigned short r = 31; // max red
        unsigned short g = ((col >> 5)  & 0x1F) / 2; // halve green
        unsigned short b = ((col >> 10) & 0x1F) / 2; // halve blue
        SPRITE_PAL[i] = r | (g << 5) | (b << 10);
    }
    gusPalRed = 1;
}

// Palette modification: restore Gus sprite palette to original
void restoreGusPalette(void) {
    for (int i = 0; i < 16; i++) {
        SPRITE_PAL[i] = spriteSheetPal[i];
    }
    gusPalRed = 0;
}

// Check if Gus overlaps any bee, if so, stun him
void checkBeeCollision(void) {
    if (gusStunTimer > 0) {
        gusStunTimer--;
        // While stunned, Gus cannot move or jump
        gus.onGround = 0;
        if (gusStunTimer == 0) {
            restoreGusPalette();  // palette modification: restore when stun ends
        }
        return;
    }

    int gusMapX = gus.x + BG_HSCROLL;

    for (int i = 0; i < NUM_BEES; i++) {
        int bx = bees[i].mapX / 4;
        int by = bees[i].mapY;
        if (collision(gusMapX, gus.mapY, GUS_WIDTH, GUS_HEIGHT, bx, by, BEE_W, BEE_H)) {
            // Hit — stun Gus
            gusStunTimer = BEE_STUN_FRAMES;
            gus.onGround = 0;
            if (gus.yVel < 2) gus.yVel = 2;  // falling
            setGusPaletteRed();
            playAnalogSound(6);
            break;
        }
    }
}

void drawBees(void) {
    for (int i = 0; i < NUM_BEES; i++) {
        int screenX = (bees[i].mapX / 4) - BG_HSCROLL;
        int screenY = bees[i].mapY - camY;

        if (screenY < -BEE_H || screenY >= SCREENHEIGHT ||
            screenX < -BEE_W || screenX >= SCREENWIDTH) {
            shadowOAM[1 + NUM_CLOUDS + i].attr0 = ATTR0_HIDE;
            continue;
        }
        // Alternate fly1/fly2 every 8 frames; use hit frame when Gus is stunned
        int beeState = (gusStunTimer > 0) ? 2 : ((beeAnimFrame / 8) % 2);
        int beeFacingLeft = (bees[i].dir == -1) ? 1 : 0;
        drawBee(1 + NUM_CLOUDS + i, screenX, screenY, beeState, beeFacingLeft);
    }
}