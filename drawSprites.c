#include "drawSprites.h"

// Tile IDs for spriteSheet (256x256 @4bpp, 32 tiles wide).
//
// Layout (tile row R, col C -> tile_id = R*32 + C):
//   Gus stand:   row0 col0  -> tile_id   0  (WIDE+MEDIUM 32x16)
//   Gus walk:    row0 col4  -> tile_id   4
//   Gus jump up: row0 col8  -> tile_id   8
//   Gus fall:    row0 col12 -> tile_id  12
//   Blake:       row2 col0  -> tile_id  64  (WIDE+MEDIUM 32x16)
//   Bee fly1:    row2 col4  -> tile_id  68  (SQUARE+SMALL 16x16)
//   Bee fly2:    row2 col6  -> tile_id  70
//   Bee hit:     row2 col8  -> tile_id  72
//   SmallCloud:  row4 col0  -> tile_id 128  (SQUARE+MEDIUM 32x32)
//   LargeCloud:  row4 col4  -> tile_id 132  (WIDE+LARGE 64x32)

static const int gusTiles[4] = {0, 4, 8, 12};
static const int beeTiles[3] = {68, 70, 72};

#define BLAKE_TILE_ID       64
#define SMALLCLOUD_TILE_ID 128
#define LARGECLOUD_TILE_ID 132

// Gus — 32x16 - WIDE + MEDIUM, 4 animation states, hflip faces left
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic) {
    shadowOAM[oamIndex].attr0 = ATTR0_Y(y) | ATTR0_REGULAR | ATTR0_4BPP | ATTR0_WIDE | (mosaic ? ATTR0_MOSAIC : 0);
    shadowOAM[oamIndex].attr1 = ATTR1_X(x) | ATTR1_MEDIUM | (hflip ? ATTR1_HFLIP : 0);
    shadowOAM[oamIndex].attr2 = gusTiles[animState] | ATTR2_PRIORITY(0) | ATTR2_PALROW(0);
}

// Blake — 32x16 - WIDE + MEDIUM
void drawBlake(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ATTR0_Y(y) | ATTR0_REGULAR | ATTR0_4BPP | ATTR0_WIDE;
    shadowOAM[oamIndex].attr1 = ATTR1_X(x) | ATTR1_MEDIUM;
    shadowOAM[oamIndex].attr2 = BLAKE_TILE_ID | ATTR2_PRIORITY(0) | ATTR2_PALROW(1);
}

// Bee — 16x16 - SQUARE + SMALL, 3 states, hflip faces left
void drawBee(int oamIndex, int x, int y, int beeState, int hflip) {
    shadowOAM[oamIndex].attr0 = ATTR0_Y(y) | ATTR0_REGULAR | ATTR0_4BPP | ATTR0_SQUARE;
    shadowOAM[oamIndex].attr1 = ATTR1_X(x) | ATTR1_SMALL | (hflip ? ATTR1_HFLIP : 0);
    shadowOAM[oamIndex].attr2 = beeTiles[beeState] | ATTR2_PRIORITY(0) | ATTR2_PALROW(1);
}

// SmallCloud — 32x32 → SQUARE + MEDIUM
void drawSmallCloud(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ATTR0_Y(y) | ATTR0_REGULAR | ATTR0_4BPP | ATTR0_SQUARE;
    shadowOAM[oamIndex].attr1 = ATTR1_X(x) | ATTR1_MEDIUM;
    shadowOAM[oamIndex].attr2 = SMALLCLOUD_TILE_ID | ATTR2_PRIORITY(0) | ATTR2_PALROW(1);
}

// LargeCloud — 64x32 → WIDE + LARGE
void drawLargeCloud(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ATTR0_Y(y) | ATTR0_REGULAR | ATTR0_4BPP | ATTR0_WIDE;
    shadowOAM[oamIndex].attr1 = ATTR1_X(x) | ATTR1_LARGE;
    shadowOAM[oamIndex].attr2 = LARGECLOUD_TILE_ID | ATTR2_PRIORITY(0) | ATTR2_PALROW(1);
}