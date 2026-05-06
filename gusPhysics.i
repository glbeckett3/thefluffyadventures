# 0 "gusPhysics.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "gusPhysics.c"
# 1 "gusPhysics.h" 1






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
# 8 "gusPhysics.h" 2
# 19 "gusPhysics.h"
int gusScreenY(void);
int getGusAnimState(void);
void resetGus0(void);
void resetGus(void);
void resetGus2(void);
void updateGus0(GAMESTATE *state);
void updateGus(GAMESTATE *state);
# 2 "gusPhysics.c" 2
# 1 "drawSprites.h" 1
# 14 "drawSprites.h"
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);


void drawBlake(int oamIndex, int x, int y);


void drawBee(int oamIndex, int x, int y, int beeState, int hflip);


void drawLargeCloud(int oamIndex, int x, int y);


void drawSmallCloud(int oamIndex, int x, int y);
# 3 "gusPhysics.c" 2
# 1 "level0Map.h" 1
# 21 "level0Map.h"
extern const unsigned short level0MapBitmap[16384];


extern const unsigned short level0MapPal[256];
# 4 "gusPhysics.c" 2
# 1 "level1Map.h" 1
# 21 "level1Map.h"
extern const unsigned short level1MapBitmap[32768];


extern const unsigned short level1MapPal[256];
# 5 "gusPhysics.c" 2
# 1 "level2Map.h" 1
# 21 "level2Map.h"
extern const unsigned short level2MapBitmap[32768];


extern const unsigned short level2MapPal[256];
# 6 "gusPhysics.c" 2
# 1 "spriteSheet.h" 1
# 21 "spriteSheet.h"
extern const unsigned short spriteSheetTiles[16384];


extern const unsigned short spriteSheetPal[256];
# 7 "gusPhysics.c" 2
# 1 "level1Game.h" 1







void initBees(void);
void updateBees(void);
void checkBeeCollision(void);
void drawBees(void);
void setGusPaletteRed(void);
void restoreGusPalette(void);
# 8 "gusPhysics.c" 2
# 1 "level2Game.h" 1
# 19 "level2Game.h"
extern int windTimer;
extern int windIndex;
extern int windVisible;

int cloudWidth(int type);
int cloudHeight(int type);
void initClouds(void);
void updateClouds(void);
int checkCloudCollision(void);
void drawClouds(void);
void initWinds(void);
void updateWindTiles(void);
void updateWinds(void);
void drawWinds(void);
# 9 "gusPhysics.c" 2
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
# 10 "gusPhysics.c" 2


int gusScreenY(void) {
    return gus.mapY - camY;
}


int getGusAnimState(void) {
    if (gus.yVel < 0) return 2;
    if (gus.yVel > 0) return 3;

    if ((~(buttons) & ((1<<5))) || (~(buttons) & ((1<<4)))) {
        return ((gusAnimFrame / 8) % 2 == 0) ? 0 : 1;
    }
    return 0;
}

void resetGus0(void) {
    gusFacingLeft = 0;
    gus.x = 30;
    gus.mapY = 118 - 16;
    gus.yVel = 0;
    gus.onGround = 1;
    gus.jumpMult = 1;
    camY = 0;
    currentLevel = 0;
    gravityFrame = 0;
}

void resetGus(void) {
    gusFacingLeft = 0;
    if (gusPalRed) restoreGusPalette();
    gus.x = 104;
    gus.mapY = (328 + 144);
    gus.yVel = 0;
    gus.onGround = 1;

    camY = 328;
    currentLevel = 1;
    initBees();
}

void resetGus2(void) {
    gusFacingLeft = 0;
    gus.x = 105;
    gus.mapY = (290 + 144 - 16);
    gus.yVel = 0;
    gus.onGround = 1;

    camY = 290;
    currentLevel = 2;
    gusStunTimer = 0;
    initClouds();
}

void updateGus0(GAMESTATE *state) {

    if ((~(buttons) & ((1<<5)))) {
        gusFacingLeft = 1;
        gus.x -= 2;
        if (gus.x < 0) gus.x = 0;
        if (collisionAtScreen(gus.x, gus.mapY + 16/2) == 1)
            gus.x += 2;
    }
    if ((~(buttons) & ((1<<4)))) {
        gusFacingLeft = 0;
        gus.x += 2;
        if (gus.x > 240 - 32) gus.x = 240 - 32;
        if (collisionAtScreen(gus.x + 32 - 1, gus.mapY + 16/2) == 1)
            gus.x -= 2;
    }


    if ((!(~(oldButtons) & ((1<<6))) && (~(buttons) & ((1<<6)))) && gus.onGround) {
        gus.yVel = -4 * gus.jumpMult;
        gus.onGround = 0;
        playAnalogSound(14);
    }


    gusAnimFrame++;
    if ((~(buttons) & ((1<<5))))gusFacingLeft = 1;
    if ((~(buttons) & ((1<<4)))) gusFacingLeft = 0;


    gravityFrame++;
    if (gravityFrame >= 3) { gravityFrame = 0; gus.yVel += 1; }
    gus.mapY += gus.yVel;


    if (gus.mapY < 0) { gus.mapY = 0; gus.yVel = 0; }
    if (gus.mapY >= 160 - 16) {
        gus.mapY = 160 - 16;
        gus.yVel = 0;
        gus.onGround = 1;
    }


    int sY = gus.mapY;
    int feetOnWall =
        collisionAtScreen(gus.x, sY + 16) == 1 ||
        collisionAtScreen(gus.x + 32/2, sY + 16) == 1 ||
        collisionAtScreen(gus.x + 32 - 1, sY + 16) == 1;

    if (feetOnWall) {
        if (gus.yVel >= 0) {
            while ((collisionAtScreen(gus.x, gus.mapY + 16) == 1 ||
                    collisionAtScreen(gus.x + 32/2, gus.mapY + 16) == 1 ||
                    collisionAtScreen(gus.x + 32 - 1, gus.mapY + 16) == 1)
                   && gus.mapY > 0) {
                gus.mapY--;
            }
            gus.yVel = 0;
        }
        gus.onGround = 1;
    } else if (gus.yVel != 0) {
        gus.onGround = 0;
    }


    if (collisionAtScreen(gus.x, sY) == 1 ||
        collisionAtScreen(gus.x + 32 - 1, sY) == 1) {
        if (gus.yVel < 0) gus.yVel = 0;
    }


    if (collisionAtScreen(gus.x + 32/2, gus.mapY + 16/2) == 3) {
        gus.jumpMult = 3;
    }

    if (collisionAtScreen(gus.x + 32/2, gus.mapY + 16/2) == 2 ||
        collisionAtScreen(gus.x + 32/2, gus.mapY) == 2) {
        *state = LEVEL1_START;
    }
}

void updateGus(GAMESTATE *state) {
    int sY = gusScreenY();


    if (gusStunTimer == 0) {
    if ((~(buttons) & ((1<<5)))) {
        gus.x -= 2;
        if (gus.x < 0) gus.x = 0;
        if (collisionAtScreen(gus.x, sY + 16/2) == 1) {
            gus.x += 2;
        }
    }
    if ((~(buttons) & ((1<<4)))) {
        gus.x += 2;
        if (gus.x > 240 - 32) gus.x = 240 - 32;
        if (collisionAtScreen(gus.x + 32 - 1, sY + 16/2) == 1) {
            gus.x -= 2;
        }
    }

    }


    if (currentLevel == 1) {
        checkBeeCollision();
    }


    if (gusStunTimer == 0) {
        if ((!(~(oldButtons) & ((1<<6))) && (~(buttons) & ((1<<6)))) && gus.onGround) {
            int jumpVel = (currentLevel == 2) ? -7 : -6;

            if (gus.jumpMult > 1) {
                int boost = (currentLevel == 2) ? 2 : 3;
                gus.yVel = jumpVel - boost;
            } else {
                gus.yVel = jumpVel;
            }
            gus.onGround = 0;
            playAnalogSound(14);

        }
    }


    gusAnimFrame++;
    beeAnimFrame++;
    if ((~(buttons) & ((1<<5)))) gusFacingLeft = 1;
    if ((~(buttons) & ((1<<4)))) gusFacingLeft = 0;
    gravityFrame++;
    if (gravityFrame >= 3) {
        gravityFrame = 0;
        gus.yVel += 1;
    }
    gus.mapY += gus.yVel;


    if (gus.mapY >= camY + 144) {
        gus.mapY = camY + 144;
        gus.yVel = 0;
        gus.onGround = 1;
    }


    sY = gusScreenY();


    if (currentLevel == 2) {
        checkCloudCollision();
    }


    if (collisionAtScreen(gus.x, gus.mapY - camY + 16) == 1 ||
        collisionAtScreen(gus.x + 32/2, gus.mapY - camY + 16) == 1 ||
        collisionAtScreen(gus.x + 32 - 1,gus.mapY - camY + 16) == 1) {
        if (gus.yVel > 0) {
            gus.mapY -= gus.yVel;
            gus.yVel = 0;
            gus.onGround = 1;
        }
    }


    if (collisionAtScreen(gus.x, gus.mapY - camY) == 1 ||
        collisionAtScreen(gus.x + 32 - 1, gus.mapY - camY) == 1) {
        if (gus.yVel < 0) {
            gus.yVel = 0;
        }
    }


    int desiredCamY = gus.mapY - 80;
    if (desiredCamY < 0) desiredCamY = 0;
    if (desiredCamY > 328) desiredCamY = 328;
    camY = desiredCamY;


    int cx = gus.x + 32 / 2;
    int cy = (gus.mapY - camY) + 16 / 2;
    int tile = collisionAtScreen(cx, cy);

    if (tile == 3) {
        gus.jumpMult = 2;
    }
    if (tile == 2) {
        if (currentLevel == 1) {
            *state = LEVEL2_START;
        } else {
            *state = WIN;
        }
        return;
    }
}
