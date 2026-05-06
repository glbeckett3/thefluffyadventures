# 0 "level1Game.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "level1Game.c"
# 1 "level1Game.h" 1





# 1 "gameState.h" 1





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
# 7 "gameState.h" 2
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
# 8 "gameState.h" 2


typedef enum {
    SPLASH,
    INSTRUCTIONS,
    LEVEL0_START,
    GAME0,
    LEVEL1_START,
    GAME,
    LEVEL2_START,
    GAME2,
    PAUSE,
    WIN
} GAMESTATE;
# 48 "gameState.h"
typedef struct {
    int x;
    int mapY;
    int yVel;
    int onGround;
    int jumpMult;
} GusState;
# 65 "gameState.h"
typedef struct {
    int mapX;
    int mapY;
    int dir;
    int speed;
    int type;
} Cloud;







typedef struct {
    int mapX;
    int mapY;
    int dir;
    int speed;
} Bee;


extern unsigned short buttons;
extern unsigned short oldButtons;
extern OBJ_ATTR shadowOAM[128];
extern int camY;
extern int currentLevel;
extern GusState gus;
extern int gravityFrame;
extern int gusAnimFrame;
extern int beeAnimFrame;
extern int gusFacingLeft;
extern int gusStunTimer;
extern int gusPalRed;
extern Cloud clouds[6];
extern Bee bees[6];


int getCollision(int mapX, int mapY);
int collisionAtScreen(int screenX, int screenY);


void setGusPaletteRed(void);
void restoreGusPalette(void);
# 7 "level1Game.h" 2

void initBees(void);
void updateBees(void);
void checkBeeCollision(void);
void drawBees(void);
void setGusPaletteRed(void);
void restoreGusPalette(void);
# 2 "level1Game.c" 2
# 1 "drawSprites.h" 1
# 14 "drawSprites.h"
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);


void drawBlake(int oamIndex, int x, int y);


void drawBee(int oamIndex, int x, int y, int beeState, int hflip);


void drawLargeCloud(int oamIndex, int x, int y);


void drawSmallCloud(int oamIndex, int x, int y);
# 3 "level1Game.c" 2
# 1 "spriteSheet.h" 1
# 21 "spriteSheet.h"
extern const unsigned short spriteSheetTiles[16384];


extern const unsigned short spriteSheetPal[256];
# 4 "level1Game.c" 2
# 1 "analogSound.h" 1
# 257 "analogSound.h"
extern enum note {

  REST = 0,
  NOTE_C2 =44,
  NOTE_CS2 =157,
  NOTE_D2 =263,
  NOTE_DS2 =363,
  NOTE_E2 =457,
  NOTE_F2 =547,
  NOTE_FS2 =631,
  NOTE_G2 =711,
  NOTE_GS2 =786,
  NOTE_A2 =856,
  NOTE_AS2 =923,
  NOTE_B2 =986,
  NOTE_C3 =1046,
  NOTE_CS3 =1102,
  NOTE_D3 =1155,
  NOTE_DS3 =1205,
  NOTE_E3 =1253,
  NOTE_F3 =1297,
  NOTE_FS3 =1339,
  NOTE_G3 =1379,
  NOTE_GS3 =1417,
  NOTE_A3 =1452,
  NOTE_AS3 =1486,
  NOTE_B3 =1517,
  NOTE_C4 =1547,
  NOTE_CS4 =1575,
  NOTE_D4 =1602,
  NOTE_DS4 =1627,
  NOTE_E4 =1650,
  NOTE_F4 =1673,
  NOTE_FS4 =1694,
  NOTE_G4 =1714,
  NOTE_GS4 =1732,
  NOTE_A4 =1750,
  NOTE_AS4 =1767,
  NOTE_B4 =1783,
  NOTE_C5 =1798,
  NOTE_CS5 =1812,
  NOTE_D5 =1825,
  NOTE_DS5 =1837,
  NOTE_E5 =1849,
  NOTE_F5 =1860,
  NOTE_FS5 =1871,
  NOTE_G5 =1881,
  NOTE_GS5 =1890,
  NOTE_A5 =1899,
  NOTE_AS5 =1907,
  NOTE_B5 =1915,
  NOTE_C6 =1923,
  NOTE_CS6 =1930,
  NOTE_D6 =1936,
  NOTE_DS6 =1943,
  NOTE_E6 =1949,
  NOTE_F6 =1954,
  NOTE_FS6 =1959,
  NOTE_G6 =1964,
  NOTE_GS6 =1969,
  NOTE_A6 =1974,
  NOTE_AS6 =1978,
  NOTE_B6 =1982,
  NOTE_C7 =1985,
  NOTE_CS7 =1989,
  NOTE_D7 =1992,
  NOTE_DS7 =1995,
  NOTE_E7 =1998,
  NOTE_F7 =2001,
  NOTE_FS7 =2004,
  NOTE_G7 =2006,
  NOTE_GS7 =2009,
  NOTE_A7 =2011,
  NOTE_AS7 =2013,
  NOTE_B7 =2015,
  NOTE_C8 =2017
} NOTES;

typedef struct noteWithDuration {
  enum note note;
  unsigned char duration;
} NoteWithDuration;

void initSound();
void playDrumSound(unsigned char r, unsigned char s, unsigned char b, unsigned char length, unsigned char steptime);
void playNoteWithDuration(NoteWithDuration *n, unsigned char duty);
void playChannel1(unsigned short note, unsigned char length, unsigned char sweepShift, unsigned char sweepTime, unsigned char sweepDir, unsigned char envStepTime, unsigned char envDir, unsigned char duty);
void playAnalogSound(unsigned short sound);
# 5 "level1Game.c" 2


static const int beeInitMapY[6] = {450, 390, 320, 240, 160, 80};
static const int beeInitX[6] = {60, 180, 80, 160, 50, 140};
static const int beeInitDir[6] = {1, -1, 1, -1, 1, -1};
static const int beeInitSpeed[6]= {3, 4, 3, 5, 4, 3};

void initBees(void) {
    for (int i = 0; i < 6; i++) {
        bees[i].mapX = beeInitX[i] * 4;
        bees[i].mapY = beeInitMapY[i];
        bees[i].dir = beeInitDir[i];
        bees[i].speed = beeInitSpeed[i];
    }
    gusStunTimer = 0;
}

void updateBees(void) {
    for (int i = 0; i < 6; i++) {
        bees[i].mapX += bees[i].dir * bees[i].speed;
        int maxMapX = (248 - 16) * 4;
        if (bees[i].mapX < 8 * 4) {
            bees[i].mapX = 8 * 4;
            bees[i].dir = 1;
        } else if (bees[i].mapX > maxMapX) {
            bees[i].mapX = maxMapX;
            bees[i].dir = -1;
        }
    }
}


void setGusPaletteRed(void) {
    for (int i = 0; i < 16; i++) {
        unsigned short col = spriteSheetPal[i];
        unsigned short r = 31;
        unsigned short g = ((col >> 5) & 0x1F) / 2;
        unsigned short b = ((col >> 10) & 0x1F) / 2;
        ((u16 *)0x5000200)[i] = r | (g << 5) | (b << 10);
    }
    gusPalRed = 1;
}


void restoreGusPalette(void) {
    for (int i = 0; i < 16; i++) {
        ((u16 *)0x5000200)[i] = spriteSheetPal[i];
    }
    gusPalRed = 0;
}


void checkBeeCollision(void) {
    if (gusStunTimer > 0) {
        gusStunTimer--;

        gus.onGround = 0;
        if (gusStunTimer == 0) {
            restoreGusPalette();
        }
        return;
    }

    int gusMapX = gus.x + 8;

    for (int i = 0; i < 6; i++) {
        int bx = bees[i].mapX / 4;
        int by = bees[i].mapY;
        if (collision(gusMapX, gus.mapY, 32, 16, bx, by, 16, 16)) {

            gusStunTimer = 60;
            gus.onGround = 0;
            if (gus.yVel < 2) gus.yVel = 2;
            setGusPaletteRed();
            playAnalogSound(6);
            break;
        }
    }
}

void drawBees(void) {
    for (int i = 0; i < 6; i++) {
        int screenX = (bees[i].mapX / 4) - 8;
        int screenY = bees[i].mapY - camY;

        if (screenY < -16 || screenY >= 160 ||
            screenX < -16 || screenX >= 240) {
            shadowOAM[1 + 6 + i].attr0 = (2<<8);
            continue;
        }

        int beeState = (gusStunTimer > 0) ? 2 : ((beeAnimFrame / 8) % 2);
        int beeFacingLeft = (bees[i].dir == -1) ? 1 : 0;
        drawBee(1 + 6 + i, screenX, screenY, beeState, beeFacingLeft);
    }
}
