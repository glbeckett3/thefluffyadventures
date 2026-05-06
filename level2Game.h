#ifndef LEVEL2_GAME_H
#define LEVEL2_GAME_H

// Level 2 (sky): cloud platforms and wind gust tile modification

#include "gameState.h"

// Wind gust constants
#define NUM_WINDS         3
#define WIND_W            32
#define WIND_H            32
#define WIND_TILE_SLOT    240   // reserved tile slot in CHARBLOCK[4]
#define WIND_SHOW_FRAMES  180   // visible for 3 seconds
#define WIND_HIDE_FRAMES  120   // hidden for 2 seconds
#define WIND_CYCLE        (WIND_SHOW_FRAMES + WIND_HIDE_FRAMES)
#define WIND_PUSH         1     // pixels pushed per frame

// Wind state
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

// setTile: write a tile entry into screenblock sb at map position (x, y)
#define setTile(x, y, tileid, sb) (SCREENBLOCK[sb].tilemap[OFFSET(x, y, 32)] = (tileid))

#endif // LEVEL2_GAME_H