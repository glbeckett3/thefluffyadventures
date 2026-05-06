# 0 "main.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "main.c"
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
# 2 "main.c" 2
# 1 "mode0.h" 1
# 32 "mode0.h"
typedef struct {
 u16 tileimg[8192];
} CB;



typedef struct {
 u16 tilemap[1024];
} SB;
# 3 "main.c" 2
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
# 4 "main.c" 2
# 1 "print.h" 1
# 25 "print.h"
# 1 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 1 3 4
# 9 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 3 4
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 1 3 4
# 12 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 1 3 4







# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 1 3 4
# 28 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/_newlib_version.h" 1 3 4
# 29 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 2 3 4
# 9 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 2 3 4
# 41 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int8_t;

typedef unsigned char __uint8_t;
# 55 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int16_t;

typedef short unsigned int __uint16_t;
# 77 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int32_t;

typedef long unsigned int __uint32_t;
# 103 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int64_t;

typedef long long unsigned int __uint64_t;
# 134 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int_least8_t;

typedef unsigned char __uint_least8_t;
# 160 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int_least16_t;

typedef short unsigned int __uint_least16_t;
# 182 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int_least32_t;

typedef long unsigned int __uint_least32_t;
# 200 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int_least64_t;

typedef long long unsigned int __uint_least64_t;
# 214 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __intmax_t;







typedef long long unsigned int __uintmax_t;







typedef int __intptr_t;

typedef unsigned int __uintptr_t;
# 13 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 1 3 4
# 35 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 190 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 14 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 1 3 4
# 20 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 3 4
typedef __int8_t int8_t ;



typedef __uint8_t uint8_t ;







typedef __int16_t int16_t ;



typedef __uint16_t uint16_t ;







typedef __int32_t int32_t ;



typedef __uint32_t uint32_t ;







typedef __int64_t int64_t ;



typedef __uint64_t uint64_t ;






typedef __intmax_t intmax_t;




typedef __uintmax_t uintmax_t;




typedef __intptr_t intptr_t;




typedef __uintptr_t uintptr_t;
# 15 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4






typedef __int_least8_t int_least8_t;
typedef __uint_least8_t uint_least8_t;




typedef __int_least16_t int_least16_t;
typedef __uint_least16_t uint_least16_t;




typedef __int_least32_t int_least32_t;
typedef __uint_least32_t uint_least32_t;




typedef __int_least64_t int_least64_t;
typedef __uint_least64_t uint_least64_t;
# 51 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast8_t;
  typedef unsigned int uint_fast8_t;
# 61 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast16_t;
  typedef unsigned int uint_fast16_t;
# 71 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast32_t;
  typedef unsigned int uint_fast32_t;
# 81 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef long long int int_fast64_t;
  typedef long long unsigned int uint_fast64_t;
# 12 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 2 3 4
#pragma GCC diagnostic pop
# 26 "print.h" 2
# 35 "print.h"

# 35 "print.h"
uint8_t mgba_open(void);
void mgba_printf_level(int level, const char* ptr, ...);
void mgba_printf(const char* string, ...);
void mgba_break(void);
void mgba_close(void);
# 5 "main.c" 2
# 1 "drawSprites.h" 1
# 14 "drawSprites.h"
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);


void drawBlake(int oamIndex, int x, int y);


void drawBee(int oamIndex, int x, int y, int beeState, int hflip);


void drawLargeCloud(int oamIndex, int x, int y);


void drawSmallCloud(int oamIndex, int x, int y);
# 6 "main.c" 2

# 1 "splash.h" 1
# 22 "splash.h"
extern const unsigned short splashTiles[12032];


extern const unsigned short splashMap[1024];


extern const unsigned short splashPal[256];
# 8 "main.c" 2
# 1 "instructions.h" 1
# 22 "instructions.h"
extern const unsigned short instructionsTiles[8544];


extern const unsigned short instructionsMap[1024];


extern const unsigned short instructionsPal[256];
# 9 "main.c" 2
# 1 "pause.h" 1
# 22 "pause.h"
extern const unsigned short pauseTiles[6528];


extern const unsigned short pauseMap[1024];


extern const unsigned short pausePal[256];
# 10 "main.c" 2
# 1 "WIN.h" 1
# 22 "WIN.h"
extern const unsigned short winTiles[992];


extern const unsigned short winMap[1024];


extern const unsigned short winPal[256];
# 11 "main.c" 2
# 1 "level1.h" 1
# 22 "level1.h"
extern const unsigned short level1Tiles[17760];


extern const unsigned short level1Map[2048];


extern const unsigned short level1Pal[256];
# 12 "main.c" 2
# 1 "level1Map.h" 1
# 21 "level1Map.h"
extern const unsigned short level1MapBitmap[32768];


extern const unsigned short level1MapPal[256];
# 13 "main.c" 2
# 1 "spriteSheet.h" 1
# 21 "spriteSheet.h"
extern const unsigned short spriteSheetTiles[16384];


extern const unsigned short spriteSheetPal[256];
# 14 "main.c" 2
# 1 "level2.h" 1
# 22 "level2.h"
extern const unsigned short level2Tiles[5504];


extern const unsigned short level2Map[2048];


extern const unsigned short level2Pal[256];
# 15 "main.c" 2
# 1 "level2Map.h" 1
# 21 "level2Map.h"
extern const unsigned short level2MapBitmap[32768];


extern const unsigned short level2MapPal[256];
# 16 "main.c" 2
# 1 "level2StartScreen.h" 1
# 22 "level2StartScreen.h"
extern const unsigned short level2StartScreenTiles[5792];


extern const unsigned short level2StartScreenMap[1024];


extern const unsigned short level2StartScreenPal[256];
# 17 "main.c" 2
# 1 "wind.h" 1
# 21 "wind.h"
extern const unsigned short windTiles[256];


extern const unsigned short windPal[256];
# 18 "main.c" 2
# 1 "level0.h" 1
# 22 "level0.h"
extern const unsigned short level0Tiles[2752];


extern const unsigned short level0Map[1024];


extern const unsigned short level0Pal[256];
# 19 "main.c" 2
# 1 "level0Map.h" 1
# 21 "level0Map.h"
extern const unsigned short level0MapBitmap[16384];


extern const unsigned short level0MapPal[256];
# 20 "main.c" 2
# 1 "level0StartScreen.h" 1
# 22 "level0StartScreen.h"
extern const unsigned short level0StartScreenTiles[4928];


extern const unsigned short level0StartScreenMap[1024];


extern const unsigned short level0StartScreenPal[256];
# 21 "main.c" 2
# 1 "level1StartScreen.h" 1
# 22 "level1StartScreen.h"
extern const unsigned short level1StartScreenTiles[5760];


extern const unsigned short level1StartScreenMap[1024];


extern const unsigned short level1StartScreenPal[256];
# 22 "main.c" 2

# 1 "gameState.h" 1
# 10 "gameState.h"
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
# 24 "main.c" 2
# 1 "music.h" 1
# 10 "music.h"
void initMusic(void);
void stopMusic(void);
# 25 "main.c" 2
# 1 "cloudsFly.h" 1
# 22 "cloudsFly.h"
extern const unsigned short cloudsFlyTiles[3552];


extern const unsigned short cloudsFlyMap[2048];


extern const unsigned short cloudsFlyPal[256];
# 26 "main.c" 2
# 1 "balloonDogs.h" 1
# 22 "balloonDogs.h"
extern const unsigned short balloonDogsTiles[1520];


extern const unsigned short balloonDogsMap[1024];


extern const unsigned short balloonDogsPal[256];
# 27 "main.c" 2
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
# 28 "main.c" 2
# 1 "digitalSound.h" 1



void setupSounds();
void playSoundA(const signed char* sound, int length, int loops);
void playSoundB(const signed char* sound, int length, int loops);

void pauseSounds();
void unpauseSounds();
void stopSounds();
# 49 "digitalSound.h"
typedef struct{
    const signed char* data;
    int dataLength;
    int isPlaying;
    int looping;
    int durationInVBlanks;
    int vBlankCount;
} SOUND;

extern SOUND soundA;
extern SOUND soundB;
# 29 "main.c" 2
# 1 "gusPhysics.h" 1
# 19 "gusPhysics.h"
int gusScreenY(void);
int getGusAnimState(void);
void resetGus0(void);
void resetGus(void);
void resetGus2(void);
void updateGus0(GAMESTATE *state);
void updateGus(GAMESTATE *state);
# 30 "main.c" 2
# 1 "level1Game.h" 1







void initBees(void);
void updateBees(void);
void checkBeeCollision(void);
void drawBees(void);
void setGusPaletteRed(void);
void restoreGusPalette(void);
# 31 "main.c" 2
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
# 32 "main.c" 2


unsigned short buttons = 0;
unsigned short oldButtons = 0;
OBJ_ATTR shadowOAM[128];

int camY = 328;


int cloudsScrollY = 0;
int balloonScrollX = 0;
int balloonDir = 1;
int balloonTimer = 0;
int balloonScrollY = 48;
int balloonYDir = 1;



int currentLevel = 1;

GusState gus;
int gravityFrame = 0;
int gusAnimFrame = 0;
int beeAnimFrame = 0;
int gusFacingLeft = 0;
int gusStunTimer = 0;
int gusPalRed = 0;

Cloud clouds[6];
Bee bees[6];


int getCollision(int mapX, int mapY) {
    int index, nibble, val;
    if (currentLevel == 0) {
        if (mapX < 0 || mapX >= 256 || mapY < 0 || mapY >= 256) return 1;
        index = mapY * 64 + mapX / 4;
        nibble = mapX % 4;
        val = (level0MapBitmap[index] >> (nibble * 4)) & 0xF;
    } else {
        if (mapX < 0 || mapX >= 256 || mapY < 0 || mapY >= 512) return 1;
        index = mapY * 64 + mapX / 4;
        nibble = mapX % 4;
        if (currentLevel == 1) {
            val = (level1MapBitmap[index] >> (nibble * 4)) & 0xF;
        } else {
            val = (level2MapBitmap[index] >> (nibble * 4)) & 0xF;
        }
    }
    return val;
}

int collisionAtScreen(int screenX, int screenY) {
    int mapX, mapY;
    if (currentLevel == 0) {
        mapX = screenX;
        mapY = screenY;
    } else {
        mapX = screenX + 8;
        mapY = screenY + camY;
    }
    return getCollision(mapX, mapY);
}


static void loadBackground(const unsigned short *pal, unsigned int palLen,
                            const unsigned short *tiles, unsigned int tilesLen,
                            const unsigned short *map, unsigned int mapLen) {
    DMANow(3, pal, ((unsigned short *)0x5000000), (palLen / 2) | (0 << 26));
    DMANow(3, tiles, &((CB*) 0x6000000)[0], (tilesLen / 2) | (0 << 26));
    DMANow(3, map, &((SB*) 0x6000000)[28], (mapLen / 2) | (0 << 26));
}


static void initSplash(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(splashPal, 512, splashTiles, 24064, splashMap, 2048);
}

static void initInstructions(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(instructionsPal, 512, instructionsTiles, 17088, instructionsMap, 2048);
}

static void initPause(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(pausePal, 512, pauseTiles, 13056, pauseMap, 2048);
}

static void initWin(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));

    DMANow(3, winTiles, &((CB*) 0x6000000)[0], (1984 / 2) | (0 << 26));
    DMANow(3, winMap, &((SB*) 0x6000000)[31], (2048 / 2) | (0 << 26));
    DMANow(3, winPal, ((unsigned short *)0x5000000), 16);
    ((unsigned short *)0x5000000)[0] = 0x0000;
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((31) << 8) | (0 << 7) | (0 << 14) | (0 << 0);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    DMANow(3, cloudsFlyTiles, &((CB*) 0x6000000)[1], (7104 / 2) | (0 << 26));
    DMANow(3, cloudsFlyMap, &((SB*) 0x6000000)[28], (4096 / 2) | (0 << 26));
    DMANow(3, cloudsFlyPal, ((unsigned short *)0x5000000) + 16, 16);
    for (int i = 0; i < 2048; i++) {
        ((SB*) 0x6000000)[28].tilemap[i] = (((SB*) 0x6000000)[28].tilemap[i] & 0x0FFF) | (1 << 12);
    }
    (*(volatile unsigned short*) 0x400000A) = ((1) << 2) | ((28) << 8) | (0 << 7) | (2 << 14) | (3 << 0);
    (*(volatile unsigned short*) 0x04000014) = 0;
    (*(volatile unsigned short*) 0x04000016) = 0;

    DMANow(3, balloonDogsTiles, &((CB*) 0x6000000)[2], (3040 / 2) | (0 << 26));
    DMANow(3, balloonDogsMap, &((SB*) 0x6000000)[30], (2048 / 2) | (0 << 26));
    DMANow(3, balloonDogsPal, ((unsigned short *)0x5000000) + 32, 16);
    ((unsigned short *)0x5000000)[32] = 0x0000;
    for (int i = 0; i < 1024; i++) {
        ((SB*) 0x6000000)[30].tilemap[i] = (((SB*) 0x6000000)[30].tilemap[i] & 0x0FFF) | (2 << 12);
    }
    (*(volatile unsigned short*) 0x400000C) = ((2) << 2) | ((30) << 8) | (0 << 7) | (0 << 14) | (2 << 0);
    (*(volatile unsigned short*) 0x04000018) = 0;
    (*(volatile unsigned short*) 0x0400001A) = 48;


    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << (8 + (1 % 4))) | (1 << (8 + (2 % 4)));


    cloudsScrollY = 0;
    balloonScrollX = 0;
    balloonDir = 1;
    balloonTimer = 0;
    balloonScrollY = 48;
    balloonYDir = 1;
}

static void initLevel0Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(level0StartScreenPal, 512, level0StartScreenTiles, 9856, level0StartScreenMap, 2048);
}

static void initLevel1Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(level1StartScreenPal, 512, level1StartScreenTiles, 11520, level1StartScreenMap, 2048);
}

static void initLevel2Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4)));
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((28) << 8) | (1 << 7) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    loadBackground(level2StartScreenPal, 512, level2StartScreenTiles, 11584, level2StartScreenMap, 2048);
}

static void initGame0(void) {



    hideSprites();
    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
    DMANow(3, level0Pal, ((unsigned short *)0x5000000), (512 / 2) | (0 << 26));
    DMANow(3, level0Tiles, &((CB*) 0x6000000)[2], (5504 / 2) | (0 << 26));
    DMANow(3, spriteSheetTiles, &((CB*) 0x6000000)[4], (32768 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200), (512 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200) + 16, (16 * 2 / 2) | (0 << 26));
    DMANow(3, level0Map, &((SB*) 0x6000000)[22], (2048 / 2) | (0 << 26));

    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12) | (0 << 6);
    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((22) << 8) | (0 << 7) | (0 << 14);

    resetGus0();
}

static void initGame(void) {


    DMANow(3, level1Pal, ((unsigned short *)0x5000000), (512 / 2) | (0 << 26));
    DMANow(3, level1Tiles, &((CB*) 0x6000000)[0], (35520 / 2) | (0 << 26));
    DMANow(3, spriteSheetTiles, &((CB*) 0x6000000)[4], (32768 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200), (512 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200) + 16, (16 * 2 / 2) | (0 << 26));
    DMANow(3, level1Map, &((SB*) 0x6000000)[18], (4096 / 2) | (0 << 26));

    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12) | (0 << 6);
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((18) << 8) | (0 << 7) | (2 << 14);

    resetGus();
}

static void initGame2(void) {
    DMANow(3, level2Pal, ((unsigned short *)0x5000000), (512 / 2) | (0 << 26));
    DMANow(3, level2Tiles, &((CB*) 0x6000000)[0], (11008 / 2) | (0 << 26));
    DMANow(3, spriteSheetTiles, &((CB*) 0x6000000)[4], (32768 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200), (512 / 2) | (0 << 26));
    DMANow(3, spriteSheetPal, ((u16 *)0x5000200) + 16, (16 * 2 / 2) | (0 << 26));
    DMANow(3, windTiles, &((CB*) 0x6000000)[0].tileimg[344*16], (512 / 2) | (0 << 26));
    DMANow(3, windPal, ((unsigned short *)0x5000000) + 240, (16 * 2 / 2) | (0 << 26));
    DMANow(3, level2Map, &((SB*) 0x6000000)[18], (4096 / 2) | (0 << 26));

    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12) | (0 << 6);
    (*(volatile unsigned short*) 0x4000008) = ((0) << 2) | ((18) << 8) | (0 << 7) | (2 << 14);

    resetGus2();
    initWinds();
}


void setupInterrupts(void);
void interruptHandler(void);

int main(void) {

    GAMESTATE state = SPLASH;
    GAMESTATE prevState = WIN;
    *(volatile u16 *)0x04000084 = (1<<7);
    *(u16*)0x04000080 = (((5) & 7) << 0) |
                     (((5) & 7) << 4) |
                     (1 << 8) | (1 << 12) |
                     (1 << 9) | (1 << 13) |
                     (1 << 10) | (1 << 14) |
                     (1 << 11) | (1 << 15);

    *(volatile u16*)0x04000082 = (1<<1) |
                     (1<<2) |
                     (3<<8) |
                     (0<<10) |
                     (1<<11) |
                     (1<<3) |
                     (3<<12) |
                     (1<<14) |
                     (1<<15);

    setupInterrupts();
    initMusic();

    while (1) {
        oldButtons = buttons;
        buttons = (*(volatile unsigned short *)0x04000130);

        if (state != prevState) {
            int wasInPause = (prevState == PAUSE);
            prevState = state;
            if (!wasInPause) {
                switch (state) {
                    case SPLASH:
                        initSplash();
                        break;
                    case INSTRUCTIONS:
                        initInstructions();
                        break;
                    case LEVEL0_START:
                        initLevel0Start();
                        break;
                    case GAME0:
                        initGame0();
                        break;
                    case LEVEL1_START:
                        initLevel1Start();
                        break;
                    case GAME:
                        initGame();
                        break;
                    case LEVEL2_START:
                        initLevel2Start();
                        break;
                    case GAME2:
                        initGame2();
                        break;
                    case PAUSE:
                        initPause();
                        break;
                    case WIN:
                        initWin();
                        break;
                }
            } else {

                if (state == SPLASH) {
                    initSplash();
                } else {

                    int savedX = gus.x;
                    int savedMapY = gus.mapY;
                    int savedYVel = gus.yVel;
                    int savedOG = gus.onGround;
                    int savedJM = gus.jumpMult;
                    int savedCamY = camY;
                    int savedStun = gusStunTimer;
                    int savedWindTimer = windTimer;
                    int savedWindIndex = windIndex;

                    Bee savedBees[6];
                    for (int i = 0; i < 6; i++) savedBees[i] = bees[i];

                    Cloud savedClouds[6];
                    for (int i = 0; i < 6; i++) savedClouds[i] = clouds[i];

                    if (state == GAME0) {
                        initGame0();
                    } else if (state == GAME) {
                        initGame();
                    } else if (state == GAME2) {
                        initGame2();
                    }


                    gus.x = savedX;
                    gus.mapY = savedMapY;
                    gus.yVel = savedYVel;
                    gus.onGround = savedOG;
                    gus.jumpMult = savedJM;
                    camY = savedCamY;
                    gusStunTimer = savedStun;
                    windTimer = savedWindTimer;
                    windIndex = savedWindIndex;

                    for (int i = 0; i < 6; i++) bees[i] = savedBees[i];
                    for (int i = 0; i < 6; i++) clouds[i] = savedClouds[i];
                }
            }
        }

        switch (state) {
            case SPLASH:
                if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
                    state = LEVEL0_START;
                } else if ((!(~(oldButtons) & ((1<<0))) && (~(buttons) & ((1<<0))))) {
                    state = INSTRUCTIONS;
                }
                break;

            case INSTRUCTIONS:
                if ((!(~(oldButtons) & ((1<<1))) && (~(buttons) & ((1<<1))))) {
                    state = SPLASH;
                } else if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
                    state = LEVEL0_START;
                }
                break;

            case LEVEL0_START:
                if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
                    state = GAME0;
                } else if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
                    state = SPLASH;
                }
                break;

            case GAME0:
                (*(volatile unsigned short*) 0x04000010) = 0;
                (*(volatile unsigned short*) 0x04000012) = 0;
                updateGus0(&state);
                hideSprites();
                drawGus(0, gus.x, gus.mapY, getGusAnimState(), !gusFacingLeft, 0);
                DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
                if ((!(~(oldButtons) & ((1<<1))) && (~(buttons) & ((1<<1))))) state = PAUSE;
                break;

            case LEVEL1_START:
                if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
                    state = GAME;
                } else if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
                    state = SPLASH;
                }
                break;

            case GAME:
                updateBees();
                updateGus(&state);
                (*(volatile unsigned short*) 0x04000010) = 8;
                (*(volatile unsigned short*) 0x04000012) = camY;
                hideSprites();
                drawBees();

                if (gusStunTimer > 0) {
                    int mosaicSize = 1 + (gusStunTimer * 3 / 60);
                    *(volatile unsigned int*)0x400004C = (((mosaicSize-1) & 0xF) << 8) | (((mosaicSize-1) & 0xF) << 12);
                } else {
                    *(volatile unsigned int*)0x400004C = 0;
                }
                drawGus(0, gus.x, gusScreenY(), getGusAnimState(), !gusFacingLeft, gusStunTimer > 0);
                DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
                if ((!(~(oldButtons) & ((1<<1))) && (~(buttons) & ((1<<1))))) state = PAUSE;
                break;

            case LEVEL2_START:
                if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
                    state = GAME2;
                } else if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
                    state = SPLASH;
                }
                break;

            case GAME2:
                updateClouds();
                updateWindTiles();
                updateWinds();
                updateGus(&state);
                (*(volatile unsigned short*) 0x04000010) = 8;
                (*(volatile unsigned short*) 0x04000012) = camY;
                hideSprites();
                drawClouds();
                drawWinds();

                {
                    int blakeScreenY = 70 - camY;
                    if (blakeScreenY < 160 && blakeScreenY > -16) {
                        drawBlake(16, 190, blakeScreenY);
                    } else {
                        shadowOAM[16].attr0 = (2<<8);
                    }
                }

                if (gusStunTimer > 0) {
                    int mosaicSize = 1 + (gusStunTimer * 3 / 60);
                    *(volatile unsigned int*)0x400004C = (((mosaicSize-1) & 0xF) << 8) | (((mosaicSize-1) & 0xF) << 12);
                } else {
                    *(volatile unsigned int*)0x400004C = 0;
                }
                drawGus(0, gus.x, gusScreenY(), getGusAnimState(), !gusFacingLeft, gusStunTimer > 0);
                DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), (128 * sizeof(OBJ_ATTR) / 2) | (0 << 26));
                if ((!(~(oldButtons) & ((1<<1))) && (~(buttons) & ((1<<1))))) state = PAUSE;
                break;

            case PAUSE:
                if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {

                    if (currentLevel == 2) {
                        state = GAME2;
                    } else if (currentLevel == 0) {
                        state = GAME0;
                    } else {
                        state = GAME;
                    }
                } else if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
                    state = SPLASH;
                }
                break;

            case WIN:
                cloudsScrollY--;
                if (cloudsScrollY < 0) cloudsScrollY += 512;
                (*(volatile unsigned short*) 0x04000016) = cloudsScrollY;
                balloonTimer++;
                if (balloonTimer >= 6) {
                    balloonTimer = 0;

                    balloonScrollX += balloonDir;
                    if (balloonScrollX >= 20) {
                        balloonScrollX = 20;
                        balloonDir = -1;
                    } else if (balloonScrollX <= 0) {
                        balloonScrollX = 0;
                        balloonDir = 1;
                    }
                }
                (*(volatile unsigned short*) 0x04000018) = balloonScrollX;
                (*(volatile unsigned short*) 0x0400001A) = 48;

                if ((!(~(oldButtons) & ((1<<0))) && (~(buttons) & ((1<<0))))) {
                    state = SPLASH;
                }
                break;
        }
        waitForVBlank();
    }
    return 0;
}

void setupInterrupts(void) {
    *(unsigned short*)0x4000208 = 0;
    *(unsigned short*)0x4000200 |= (1 << 0);
    *(unsigned short*)0x4000004 |= (1 << 3);
    *((ihp*)0x03007FFC) = interruptHandler;
    *(unsigned short*)0x4000208 = 1;
}

void interruptHandler(void) {
    *(unsigned short*)0x4000208 = 0;

    if (*(volatile unsigned short*)0x4000202 & (1 << 0)) {
        if (soundA.isPlaying) {
            soundA.vBlankCount++;
            if (soundA.vBlankCount >= soundA.durationInVBlanks) {
                if (soundA.looping) {
                    playSoundA(soundA.data, soundA.dataLength, soundA.looping);
                } else {
                    soundA.isPlaying = 0;
                    *(volatile unsigned short*)0x4000102 = (0<<7);
                    ((DMAChannel*)0x040000B0)[1].ctrl = 0;
                }
            }
        }
    }

    *(volatile unsigned short*)0x4000202 = *(volatile unsigned short*)0x4000202;
    *(unsigned short*)0x4000208 = 1;
}
