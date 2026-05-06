#ifndef DRAW_SPRITES_H
#define DRAW_SPRITES_H

#include "gba.h"
#include "sprites.h"

// Gus animation state constants
#define GUS_ANIM_STAND  0
#define GUS_ANIM_WALK   1
#define GUS_ANIM_JUMP   2
#define GUS_ANIM_FALL   3

// Gus — 32x16, 4 animation states, hflip=1 faces left
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);

// Blake — 32x16
void drawBlake(int oamIndex, int x, int y);

// Bee — 16x16, 3 states: 0=fly1, 1=fly2, 2=hit, hflip=1 faces left
void drawBee(int oamIndex, int x, int y, int beeState, int hflip);

// LargeCloud — 64x32
void drawLargeCloud(int oamIndex, int x, int y);

// SmallCloud — 32x32
void drawSmallCloud(int oamIndex, int x, int y);

#endif // DRAW_SPRITES_H