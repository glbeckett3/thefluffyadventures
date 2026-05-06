# 0 "drawSprites.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "drawSprites.c"
# 1 "drawSprites.h" 1



# 1 "gba.h" 1




typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;
typedef signed long long s64;
typedef unsigned long long u64;
typedef void (*ihp)(void);






extern volatile unsigned short *videoBuffer;
# 44 "gba.h"
int collision(int x1, int y1, int width1, int height1, int x2, int y2, int width2, int height2);


void waitForVBlank();
# 63 "gba.h"
extern unsigned short oldButtons;
extern unsigned short buttons;




typedef volatile struct {
    volatile void* src;
    volatile void* dest;
    unsigned int ctrl;
} DMAChannel;
# 97 "gba.h"
void DMANow(int channel, const volatile void *src, volatile void *dest, unsigned int ctrl);
# 5 "drawSprites.h" 2
# 1 "sprites.h" 1
# 10 "sprites.h"
typedef struct {
  u16 attr0;
  u16 attr1;
  u16 attr2;
  u16 fill;
} OBJ_ATTR;



extern OBJ_ATTR shadowOAM[128];
# 64 "sprites.h"
void hideSprites();


typedef struct {
  int x;
  int y;
  int xVel;
  int yVel;
  int width;
  int height;
  int timeUntilNextFrame;
  int direction;
  int isAnimating;
  int currentFrame;
  int numFrames;
  u8 oamIndex;
} SPRITE;
# 6 "drawSprites.h" 2
# 14 "drawSprites.h"
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);


void drawBlake(int oamIndex, int x, int y);


void drawBee(int oamIndex, int x, int y, int beeState, int hflip);


void drawLargeCloud(int oamIndex, int x, int y);


void drawSmallCloud(int oamIndex, int x, int y);
# 2 "drawSprites.c" 2
# 17 "drawSprites.c"
static const int gusTiles[4] = {0, 4, 8, 12};
static const int beeTiles[3] = {68, 70, 72};






void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic) {
    shadowOAM[oamIndex].attr0 = ((y) & 0xFF) | (0<<8) | (0<<13) | (1<<14) | (mosaic ? (1<<12) : 0);
    shadowOAM[oamIndex].attr1 = ((x) & 0x1FF) | (2<<14) | (hflip ? (1<<12) : 0);
    shadowOAM[oamIndex].attr2 = gusTiles[animState] | (((0) & 3) << 10) | (((0) & 0xF) <<12);
}


void drawBlake(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ((y) & 0xFF) | (0<<8) | (0<<13) | (1<<14);
    shadowOAM[oamIndex].attr1 = ((x) & 0x1FF) | (2<<14);
    shadowOAM[oamIndex].attr2 = 64 | (((0) & 3) << 10) | (((1) & 0xF) <<12);
}


void drawBee(int oamIndex, int x, int y, int beeState, int hflip) {
    shadowOAM[oamIndex].attr0 = ((y) & 0xFF) | (0<<8) | (0<<13) | (0<<14);
    shadowOAM[oamIndex].attr1 = ((x) & 0x1FF) | (1<<14) | (hflip ? (1<<12) : 0);
    shadowOAM[oamIndex].attr2 = beeTiles[beeState] | (((0) & 3) << 10) | (((1) & 0xF) <<12);
}


void drawSmallCloud(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ((y) & 0xFF) | (0<<8) | (0<<13) | (0<<14);
    shadowOAM[oamIndex].attr1 = ((x) & 0x1FF) | (2<<14);
    shadowOAM[oamIndex].attr2 = 128 | (((0) & 3) << 10) | (((1) & 0xF) <<12);
}


void drawLargeCloud(int oamIndex, int x, int y) {
    shadowOAM[oamIndex].attr0 = ((y) & 0xFF) | (0<<8) | (0<<13) | (1<<14);
    shadowOAM[oamIndex].attr1 = ((x) & 0x1FF) | (3<<14);
    shadowOAM[oamIndex].attr2 = 132 | (((0) & 3) << 10) | (((1) & 0xF) <<12);
}
