#include "level2Game.h"
#include "drawSprites.h"
#include "mode0.h"
#include "wind.h"

// Cloud system
//  [0] mapY=400  LARGE  static      easy first step off tree
//  [1] mapY=345  SMALL  moving      zig right
//  [2] mapY=285  LARGE  moving      zag left, faster
//  [3] mapY=230  SMALL  static      zig right
//  [4] mapY=170  LARGE  moving      zag left
//  [5] mapY=115  SMALL  moving fast zig right

static const int cloudInitMapY[NUM_CLOUDS] = {400, 345, 285, 230, 170, 115};
static const int cloudInitX[NUM_CLOUDS] = {20, 160, 40, 150, 15, 155};
static const int cloudInitDir[NUM_CLOUDS] = {1, -1, 1, -1, 1, -1};
static const int cloudInitSpeed[NUM_CLOUDS] = {0, 8, 12, 0, 8, 16};
static const int cloudInitType[NUM_CLOUDS] = {CLOUD_LARGE, CLOUD_SMALL, CLOUD_LARGE,
                                                CLOUD_SMALL, CLOUD_LARGE, CLOUD_SMALL};

int cloudWidth(int type) {
    return (type == CLOUD_LARGE) ? LARGE_CLOUD_W : SMALL_CLOUD_W;
}

int cloudHeight(int type) {
    return (type == CLOUD_LARGE) ? LARGE_CLOUD_H : SMALL_CLOUD_H;
}

void initClouds(void) {
    for (int i = 0; i < NUM_CLOUDS; i++) {
        clouds[i].mapX = cloudInitX[i] * 4;
        clouds[i].mapY = cloudInitMapY[i];
        clouds[i].dir = cloudInitDir[i];
        clouds[i].speed = cloudInitSpeed[i];
        clouds[i].type = cloudInitType[i];
    }
}

void updateClouds(void) {
    for (int i = 0; i < NUM_CLOUDS; i++) {
        if (clouds[i].speed == 0) continue;   // static cloud
        clouds[i].mapX += clouds[i].dir * clouds[i].speed;
        int maxMapX = (255 - cloudWidth(clouds[i].type)) * 4;
        if (clouds[i].mapX < 0) {
            clouds[i].mapX = 0;
            clouds[i].dir  = 1;
        } else if (clouds[i].mapX > maxMapX) {
            clouds[i].mapX = maxMapX;
            clouds[i].dir  = -1;
        }
    }
}

int checkCloudCollision(void) {
    int gusMapX = gus.x + BG_HSCROLL;
    int gusFeet = gus.mapY + GUS_HEIGHT;

    for (int i = 0; i < NUM_CLOUDS; i++) {
        int cx = clouds[i].mapX / 4;
        int cy = clouds[i].mapY;
        int cw = cloudWidth(clouds[i].type);
        int ch = cloudHeight(clouds[i].type);

        // Carry Gus horizontally when standing on this cloud
        if (gus.onGround && clouds[i].speed > 0 &&
            gusFeet >= cy - 2 && gusFeet <= cy + 2 &&
            gusMapX + GUS_WIDTH - 1 >= cx && gusMapX <= cx + cw - 1) {
            int dx = clouds[i].dir * clouds[i].speed;
            gus.x += dx / 4;
            if (gus.x < 0) gus.x = 0;
            if (gus.x > SCREENWIDTH - GUS_WIDTH) gus.x = SCREENWIDTH - GUS_WIDTH;
        }

        //  Landing collision
        if (gus.yVel <= 0) continue;
        int prevFeet = gusFeet - gus.yVel;
        if (prevFeet <= cy && gusFeet >= cy &&
            collision(gusMapX, gus.mapY, GUS_WIDTH, GUS_HEIGHT, cx, cy, cw, ch)) {
            gus.mapY = cy - GUS_HEIGHT;
            gus.yVel = 0;
            gus.onGround = 1;
            return 1;
        }
    }
    return 0;
}

void drawClouds(void) {
    for (int i = 0; i < NUM_CLOUDS; i++) {
        int screenX = (clouds[i].mapX / 4) - BG_HSCROLL;
        int screenY = clouds[i].mapY - camY;
        int w = cloudWidth(clouds[i].type);
        int h = cloudHeight(clouds[i].type);

        if (screenY < -h || screenY >= SCREENHEIGHT ||
            screenX < -w || screenX >= SCREENWIDTH) {
            shadowOAM[1 + i].attr0 = ATTR0_HIDE;
            continue;
        }

        if (clouds[i].type == CLOUD_LARGE) {
            drawLargeCloud(1 + i, screenX, screenY);
        } else {
            drawSmallCloud(1 + i, screenX, screenY);
        }
    }
}

// Wind gust system
#define WIND_BG_TILE_SLOT  344
#define WIND_BG_PAL_ROW    15
#define setTile(x, y, tileid, sb) (SCREENBLOCK[sb].tilemap[OFFSET(x, y, 32)] = (tileid))

static const int windMapY[NUM_WINDS] = {370, 257, 142};
static const int windX[NUM_WINDS]    = {160,  40, 150};

int windTimer   = 0;
int windIndex   = 0;
int windVisible = 0;
static int prevWindVis = -1;


static void setWindTiles(int show, int hflip) {
    int tx = (windX[windIndex] + BG_HSCROLL) / 8;  // tile column in map
    int ty = windMapY[windIndex] / 8; // tile row in map

    for (int row = 0; row < 4; row++) {
        for (int col = 0; col < 4; col++) {
            int map_ty   = ty + row;
            int sb       = (map_ty < 32) ? 18 : 19;
            int local_ty = (map_ty < 32) ? map_ty : map_ty - 32;

            unsigned short tileid = 0; // 0 = blank tile when hiding
            if (show) {
                // When hflipping: reverse column order AND set hflip bit per tile
                int srcCol  = hflip ? (3 - col) : col;
                int srcTile = row * 4 + srcCol;
                tileid = (WIND_BG_TILE_SLOT + srcTile)
                       | (WIND_BG_PAL_ROW << 12)
                       | (hflip ? (1 << 10) : 0);
            }
            setTile(tx + col, local_ty, tileid, sb);
        }
    }
}

void initWinds(void) {
    windTimer   = 0;
    windIndex   = 0;
    windVisible = 0;
    prevWindVis = -1;
    setWindTiles(0, 0);
}

void updateWindTiles(void) {
    windTimer++;
    if (windTimer >= WIND_CYCLE) {
        windTimer = 0;
        windIndex = (windIndex + 1) % NUM_WINDS;
    }
    int nowVisible = (windTimer < WIND_SHOW_FRAMES) ? 1 : 0;
    if (nowVisible != prevWindVis) {
        int hflip = (windX[windIndex] < SCREENWIDTH / 2) ? 1 : 0;
        setWindTiles(nowVisible, hflip);
        prevWindVis = nowVisible;
    }
    windVisible = nowVisible;
}

void updateWinds(void) {
    if (!windVisible) return;
    int gusTop  = gus.mapY;
    int gusFeet = gus.mapY + GUS_HEIGHT;
    int wTop    = windMapY[windIndex];
    int wBottom = windMapY[windIndex] + WIND_H;
    if (gusTop < wBottom && gusFeet > wTop) {
        if (windX[windIndex] < SCREENWIDTH / 2) {
            gus.x += WIND_PUSH;
            if (gus.x > SCREENWIDTH - GUS_WIDTH) gus.x = SCREENWIDTH - GUS_WIDTH;
        } else {
            gus.x -= WIND_PUSH;
            if (gus.x < 0) gus.x = 0;
        }
    }
}

void drawWinds(void) {
    for (int i = 0; i < NUM_WINDS; i++)
        shadowOAM[1 + NUM_CLOUDS + NUM_BEES + i].attr0 = ATTR0_HIDE;
}