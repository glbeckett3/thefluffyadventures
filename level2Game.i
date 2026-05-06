# 0 "level2Game.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "level2Game.c"
# 1 "level2Game.h" 1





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
# 7 "level2Game.h" 2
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
# 2 "level2Game.c" 2
# 1 "drawSprites.h" 1
# 14 "drawSprites.h"
void drawGus(int oamIndex, int x, int y, int animState, int hflip, int mosaic);


void drawBlake(int oamIndex, int x, int y);


void drawBee(int oamIndex, int x, int y, int beeState, int hflip);


void drawLargeCloud(int oamIndex, int x, int y);


void drawSmallCloud(int oamIndex, int x, int y);
# 3 "level2Game.c" 2
# 1 "mode0.h" 1
# 32 "mode0.h"
typedef struct {
 u16 tileimg[8192];
} CB;



typedef struct {
 u16 tilemap[1024];
} SB;
# 4 "level2Game.c" 2
# 1 "wind.h" 1
# 21 "wind.h"
extern const unsigned short windTiles[256];


extern const unsigned short windPal[256];
# 5 "level2Game.c" 2
# 14 "level2Game.c"
static const int cloudInitMapY[6] = {400, 345, 285, 230, 170, 115};
static const int cloudInitX[6] = {20, 160, 40, 150, 15, 155};
static const int cloudInitDir[6] = {1, -1, 1, -1, 1, -1};
static const int cloudInitSpeed[6] = {0, 8, 12, 0, 8, 16};
static const int cloudInitType[6] = {0, 1, 0,
                                                1, 0, 1};

int cloudWidth(int type) {
    return (type == 0) ? 64 : 32;
}

int cloudHeight(int type) {
    return (type == 0) ? 32 : 32;
}

void initClouds(void) {
    for (int i = 0; i < 6; i++) {
        clouds[i].mapX = cloudInitX[i] * 4;
        clouds[i].mapY = cloudInitMapY[i];
        clouds[i].dir = cloudInitDir[i];
        clouds[i].speed = cloudInitSpeed[i];
        clouds[i].type = cloudInitType[i];
    }
}

void updateClouds(void) {
    for (int i = 0; i < 6; i++) {
        if (clouds[i].speed == 0) continue;
        clouds[i].mapX += clouds[i].dir * clouds[i].speed;
        int maxMapX = (255 - cloudWidth(clouds[i].type)) * 4;
        if (clouds[i].mapX < 0) {
            clouds[i].mapX = 0;
            clouds[i].dir = 1;
        } else if (clouds[i].mapX > maxMapX) {
            clouds[i].mapX = maxMapX;
            clouds[i].dir = -1;
        }
    }
}

int checkCloudCollision(void) {
    int gusMapX = gus.x + 8;
    int gusFeet = gus.mapY + 16;

    for (int i = 0; i < 6; i++) {
        int cx = clouds[i].mapX / 4;
        int cy = clouds[i].mapY;
        int cw = cloudWidth(clouds[i].type);
        int ch = cloudHeight(clouds[i].type);


        if (gus.onGround && clouds[i].speed > 0 &&
            gusFeet >= cy - 2 && gusFeet <= cy + 2 &&
            gusMapX + 32 - 1 >= cx && gusMapX <= cx + cw - 1) {
            int dx = clouds[i].dir * clouds[i].speed;
            gus.x += dx / 4;
            if (gus.x < 0) gus.x = 0;
            if (gus.x > 240 - 32) gus.x = 240 - 32;
        }


        if (gus.yVel <= 0) continue;
        int prevFeet = gusFeet - gus.yVel;
        if (prevFeet <= cy && gusFeet >= cy &&
            collision(gusMapX, gus.mapY, 32, 16, cx, cy, cw, ch)) {
            gus.mapY = cy - 16;
            gus.yVel = 0;
            gus.onGround = 1;
            return 1;
        }
    }
    return 0;
}

void drawClouds(void) {
    for (int i = 0; i < 6; i++) {
        int screenX = (clouds[i].mapX / 4) - 8;
        int screenY = clouds[i].mapY - camY;
        int w = cloudWidth(clouds[i].type);
        int h = cloudHeight(clouds[i].type);

        if (screenY < -h || screenY >= 160 ||
            screenX < -w || screenX >= 240) {
            shadowOAM[1 + i].attr0 = (2<<8);
            continue;
        }

        if (clouds[i].type == 0) {
            drawLargeCloud(1 + i, screenX, screenY);
        } else {
            drawSmallCloud(1 + i, screenX, screenY);
        }
    }
}






static const int windMapY[3] = {370, 257, 142};
static const int windX[3] = {160, 40, 150};

int windTimer = 0;
int windIndex = 0;
int windVisible = 0;
static int prevWindVis = -1;


static void setWindTiles(int show, int hflip) {
    int tx = (windX[windIndex] + 8) / 8;
    int ty = windMapY[windIndex] / 8;

    for (int row = 0; row < 4; row++) {
        for (int col = 0; col < 4; col++) {
            int map_ty = ty + row;
            int sb = (map_ty < 32) ? 18 : 19;
            int local_ty = (map_ty < 32) ? map_ty : map_ty - 32;

            unsigned short tileid = 0;
            if (show) {

                int srcCol = hflip ? (3 - col) : col;
                int srcTile = row * 4 + srcCol;
                tileid = (344 + srcTile)
                       | (15 << 12)
                       | (hflip ? (1 << 10) : 0);
            }
            (((SB*) 0x6000000)[sb].tilemap[((local_ty) * (32) + (tx + col))] = (tileid));
        }
    }
}

void initWinds(void) {
    windTimer = 0;
    windIndex = 0;
    windVisible = 0;
    prevWindVis = -1;
    setWindTiles(0, 0);
}

void updateWindTiles(void) {
    windTimer++;
    if (windTimer >= (180 + 120)) {
        windTimer = 0;
        windIndex = (windIndex + 1) % 3;
    }
    int nowVisible = (windTimer < 180) ? 1 : 0;
    if (nowVisible != prevWindVis) {
        int hflip = (windX[windIndex] < 240 / 2) ? 1 : 0;
        setWindTiles(nowVisible, hflip);
        prevWindVis = nowVisible;
    }
    windVisible = nowVisible;
}

void updateWinds(void) {
    if (!windVisible) return;
    int gusTop = gus.mapY;
    int gusFeet = gus.mapY + 16;
    int wTop = windMapY[windIndex];
    int wBottom = windMapY[windIndex] + 32;
    if (gusTop < wBottom && gusFeet > wTop) {
        if (windX[windIndex] < 240 / 2) {
            gus.x += 1;
            if (gus.x > 240 - 32) gus.x = 240 - 32;
        } else {
            gus.x -= 1;
            if (gus.x < 0) gus.x = 0;
        }
    }
}

void drawWinds(void) {
    for (int i = 0; i < 3; i++)
        shadowOAM[1 + 6 + 6 + i].attr0 = (2<<8);
}
