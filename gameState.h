#ifndef GAME_STATE_H
#define GAME_STATE_H

// Shared game state types, defines, and extern declarations

#include "gba.h"
#include "sprites.h"

// Game state enum
typedef enum {
    SPLASH,
    INSTRUCTIONS,
    LEVEL0_START,   // house level start screen
    GAME0,          // level 0: house (intro level)
    LEVEL1_START,   // between level 0 win and level 1
    GAME,           // level 1: forest level
    LEVEL2_START,   // between level 1 win and level 2
    GAME2,          // level 2: sky level
    PAUSE,
    WIN
} GAMESTATE;

// Collision palette indices in the collision bitmaps
#define COL_EMPTY  0
#define COL_WALL   1
#define COL_WIN    2
#define COL_BOOST  3

// Background scroll offset and camera constants
#define BG_HSCROLL       8
#define CAM_Y_INITIAL    328
#define SCREEN_CENTER_Y  80

// Background charblock/screenblock for non-game screens
#define BG_CB 0
#define BG_SB 28

// Gus dimensions and physics constants
#define GUS_SPEED        2
#define GUS_JUMP_VEL    -6
#define GRAVITY          1
#define GUS_START_X      104
#define GUS_GROUND_MAP_Y (CAM_Y_INITIAL + 144)
#define GUS_WIDTH        32
#define GUS_HEIGHT       16

// Gus state struct
typedef struct {
    int x;
    int mapY;
    int yVel;
    int onGround;
    int jumpMult;
} GusState;

// Cloud system constants
#define NUM_CLOUDS       6
#define CLOUD_LARGE      0
#define CLOUD_SMALL      1
#define LARGE_CLOUD_W   64
#define LARGE_CLOUD_H   32
#define SMALL_CLOUD_W   32
#define SMALL_CLOUD_H   32

typedef struct {
    int mapX;
    int mapY;
    int dir;
    int speed;
    int type;   // CLOUD_LARGE or CLOUD_SMALL
} Cloud;

// Bee system constants
#define NUM_BEES        6
#define BEE_W           16
#define BEE_H           16
#define BEE_STUN_FRAMES 60

typedef struct {
    int mapX;
    int mapY;
    int dir;
    int speed;
} Bee;

// Global shared state (defined in main.c)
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
extern Cloud clouds[NUM_CLOUDS];
extern Bee bees[NUM_BEES];

// Collision helpers (defined in main.c)
int getCollision(int mapX, int mapY);
int collisionAtScreen(int screenX, int screenY);

// Palette helpers (defined in level1Game.c)
void setGusPaletteRed(void);
void restoreGusPalette(void);

#endif // GAME_STATE_H
