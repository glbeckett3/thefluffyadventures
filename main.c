#include "gba.h"
#include "mode0.h"
#include "sprites.h"
#include "print.h"
#include "drawSprites.h"

#include "splash.h"
#include "instructions.h"
#include "pause.h"
#include "WIN.h"
#include "level1.h"
#include "level1Map.h"
#include "spriteSheet.h"
#include "level2.h"
#include "level2Map.h"
#include "level2StartScreen.h"
#include "wind.h"
#include "level0.h"
#include "level0Map.h"
#include "level0StartScreen.h"
#include "level1StartScreen.h"

#include "gameState.h"
#include "music.h"
#include "cloudsFly.h"
#include "balloonDogs.h"
#include "analogSound.h"
#include "digitalSound.h"
#include "gusPhysics.h"
#include "level1Game.h"
#include "level2Game.h"

// Global shared state definitions
unsigned short buttons = 0;
unsigned short oldButtons = 0;
OBJ_ATTR shadowOAM[128];

int camY = CAM_Y_INITIAL;

// WIN state parallax scroll variables
int cloudsScrollY  = 0;   // clouds scroll upward, loops
int balloonScrollX = 0;   // balloon bounces left/right
int balloonDir = 1;   // 1=right, -1=left
int balloonTimer = 0;   // slows balloon movement
int balloonScrollY = 48;  // vertical offset, drifts slightly around center
int balloonYDir = 1;   // vertical drift direction
#define CLOUDS_BG_HEIGHT  512   // cloudsFly is 256x512
#define BALLOON_BG_WIDTH  256   // balloonDogs is 256x256
#define BALLOON_SCROLL_MAX  20   // how far left/right it drifts
int currentLevel = 1;

GusState gus;
int gravityFrame = 0;
int gusAnimFrame = 0;
int beeAnimFrame = 0;
int gusFacingLeft = 0;
int gusStunTimer = 0;
int gusPalRed = 0;

Cloud clouds[NUM_CLOUDS];
Bee bees[NUM_BEES];

// Collision map helpers
int getCollision(int mapX, int mapY) {
    int index, nibble, val;
    if (currentLevel == 0) {
        if (mapX < 0 || mapX >= 256 || mapY < 0 || mapY >= 256) return COL_WALL;
        index  = mapY * 64 + mapX / 4;
        nibble = mapX % 4;
        val = (level0MapBitmap[index] >> (nibble * 4)) & 0xF;
    } else {
        if (mapX < 0 || mapX >= 256 || mapY < 0 || mapY >= 512) return COL_WALL;
        index  = mapY * 64 + mapX / 4;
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
        mapX = screenX + BG_HSCROLL;
        mapY = screenY + camY;
    }
    return getCollision(mapX, mapY);
}

// Background loading helper
static void loadBackground(const unsigned short *pal, unsigned int palLen,
                            const unsigned short *tiles, unsigned int tilesLen,
                            const unsigned short *map, unsigned int mapLen) {
    DMANow(3, pal, BG_PALETTE, (palLen / 2) | DMA_16);
    DMANow(3, tiles, &CHARBLOCK[BG_CB], (tilesLen / 2) | DMA_16);
    DMANow(3, map, &SCREENBLOCK[BG_SB], (mapLen / 2) | DMA_16);
}

// State init functions
static void initSplash(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(splashPal, splashPalLen, splashTiles, splashTilesLen, splashMap, splashMapLen);
}

static void initInstructions(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(instructionsPal, instructionsPalLen, instructionsTiles, instructionsTilesLen, instructionsMap, instructionsMapLen);
}

static void initPause(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(pausePal, pausePalLen, pauseTiles, pauseTilesLen, pauseMap, pauseMapLen);
}

static void initWin(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);

    DMANow(3, winTiles, &CHARBLOCK[0],    (winTilesLen / 2) | DMA_16);
    DMANow(3, winMap,   &SCREENBLOCK[31], (winMapLen   / 2) | DMA_16);
    DMANow(3, winPal,   BG_PALETTE,       16);  // 16 colors into row 0
    BG_PALETTE[0] = 0x0000;  // transparent
    REG_BG0CNT  = BG_CHARBLOCK(0) | BG_SCREENBLOCK(31) | BG_4BPP | BG_SIZE_SMALL | (0 << 0);
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    DMANow(3, cloudsFlyTiles, &CHARBLOCK[1],    (cloudsFlyTilesLen / 2) | DMA_16);
    DMANow(3, cloudsFlyMap,   &SCREENBLOCK[28], (cloudsFlyMapLen   / 2) | DMA_16);
    DMANow(3, cloudsFlyPal,   BG_PALETTE + 16,  16);  // 16 colors into row 1
    for (int i = 0; i < 2048; i++) {
        SCREENBLOCK[28].tilemap[i] = (SCREENBLOCK[28].tilemap[i] & 0x0FFF) | (1 << 12);
    }
    REG_BG1CNT  = BG_CHARBLOCK(1) | BG_SCREENBLOCK(28) | BG_4BPP | BG_SIZE_TALL | (3 << 0);
    REG_BG1HOFF = 0;
    REG_BG1VOFF = 0;

    DMANow(3, balloonDogsTiles, &CHARBLOCK[2],    (balloonDogsTilesLen / 2) | DMA_16);
    DMANow(3, balloonDogsMap,   &SCREENBLOCK[30], (balloonDogsMapLen   / 2) | DMA_16);
    DMANow(3, balloonDogsPal,   BG_PALETTE + 32,  16);  // 16 colors into row 2
    BG_PALETTE[32] = 0x0000;  // transparent
    for (int i = 0; i < 1024; i++) {
        SCREENBLOCK[30].tilemap[i] = (SCREENBLOCK[30].tilemap[i] & 0x0FFF) | (2 << 12);
    }
    REG_BG2CNT  = BG_CHARBLOCK(2) | BG_SCREENBLOCK(30) | BG_4BPP | BG_SIZE_SMALL | (2 << 0);
    REG_BG2HOFF = 0;
    REG_BG2VOFF = 48;

    // Enable all three BGs
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | BG_ENABLE(1) | BG_ENABLE(2);

    // Reset parallax scroll state
    cloudsScrollY = 0;
    balloonScrollX = 0;
    balloonDir = 1;
    balloonTimer = 0;
    balloonScrollY = 48;
    balloonYDir = 1;
}

static void initLevel0Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(level0StartScreenPal, level0StartScreenPalLen, level0StartScreenTiles, level0StartScreenTilesLen, level0StartScreenMap, level0StartScreenMapLen);
}

static void initLevel1Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(level1StartScreenPal, level1StartScreenPalLen, level1StartScreenTiles, level1StartScreenTilesLen, level1StartScreenMap, level1StartScreenMapLen);
}

static void initLevel2Start(void) {
    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    REG_DISPCTL = MODE(0) | BG_ENABLE(0);
    REG_BG0CNT = BG_CHARBLOCK(BG_CB) | BG_SCREENBLOCK(BG_SB) | BG_8BPP | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    loadBackground(level2StartScreenPal, level2StartScreenPalLen, level2StartScreenTiles, level2StartScreenTilesLen, level2StartScreenMap, level2StartScreenMapLen);
}

static void initGame0(void) {
    #define L0_CB 2
    #define L0_SB 22

    hideSprites();
    DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
    DMANow(3, level0Pal, BG_PALETTE, (level0PalLen / 2) | DMA_16);
    DMANow(3, level0Tiles, &CHARBLOCK[L0_CB], (level0TilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetTiles, &CHARBLOCK[4], (spriteSheetTilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetPal, SPRITE_PAL, (spriteSheetPalLen / 2) | DMA_16);
    DMANow(3, spriteSheetPal, SPRITE_PAL + 16, (16 * 2 / 2) | DMA_16);  // row 1 for non-Gus sprites
    DMANow(3, level0Map, &SCREENBLOCK[L0_SB], (level0MapLen / 2) | DMA_16);

    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE | SPRITE_MODE_2D;
    REG_BG0CNT = BG_CHARBLOCK(L0_CB) | BG_SCREENBLOCK(L0_SB) | BG_4BPP | BG_SIZE_SMALL;

    resetGus0();
}

static void initGame(void) {
    #define GAME_SB 18

    DMANow(3, level1Pal, BG_PALETTE, (level1PalLen / 2) | DMA_16);
    DMANow(3, level1Tiles, &CHARBLOCK[0], (level1TilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetTiles, &CHARBLOCK[4], (spriteSheetTilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetPal, SPRITE_PAL, (spriteSheetPalLen   / 2) | DMA_16);
    DMANow(3, spriteSheetPal, SPRITE_PAL + 16, (16 * 2 / 2) | DMA_16);  // row 1 for non-Gus sprites
    DMANow(3, level1Map, &SCREENBLOCK[GAME_SB], (level1MapLen / 2) | DMA_16);

    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE | SPRITE_MODE_2D;
    REG_BG0CNT = BG_CHARBLOCK(0) | BG_SCREENBLOCK(GAME_SB) | BG_4BPP | BG_SIZE_TALL;

    resetGus();
}

static void initGame2(void) {
    DMANow(3, level2Pal, BG_PALETTE, (level2PalLen / 2) | DMA_16);
    DMANow(3, level2Tiles, &CHARBLOCK[0], (level2TilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetTiles, &CHARBLOCK[4], (spriteSheetTilesLen / 2) | DMA_16);
    DMANow(3, spriteSheetPal, SPRITE_PAL, (spriteSheetPalLen / 2) | DMA_16);
    DMANow(3, spriteSheetPal,   SPRITE_PAL + 16, (16 * 2 / 2) | DMA_16);  // row 1 for non-Gus sprites
    DMANow(3, windTiles, &CHARBLOCK[0].tileimg[344*16], (windTilesLen / 2) | DMA_16);  // wind tiles into BG charblock slot 344
    DMANow(3, windPal, BG_PALETTE + 240, (16 * 2 / 2) | DMA_16);  // wind colors into BG palette row 15
    DMANow(3, level2Map, &SCREENBLOCK[GAME_SB], (level2MapLen / 2) | DMA_16);

    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE | SPRITE_MODE_2D;
    REG_BG0CNT  = BG_CHARBLOCK(0) | BG_SCREENBLOCK(GAME_SB) | BG_4BPP | BG_SIZE_TALL;

    resetGus2();
    initWinds();
}

// Interrupt setup
void setupInterrupts(void);
void interruptHandler(void);

int main(void) {

    GAMESTATE state = SPLASH;
    GAMESTATE prevState = WIN;
    REG_SOUNDCNT_X = SND_ENABLED;
    REG_SOUNDCNT_L = DMG_VOL_LEFT(5)  |
                     DMG_VOL_RIGHT(5) |
                     DMG_SND1_LEFT    | DMG_SND1_RIGHT |
                     DMG_SND2_LEFT    | DMG_SND2_RIGHT |
                     DMG_SND3_LEFT    | DMG_SND3_RIGHT |
                     DMG_SND4_LEFT    | DMG_SND4_RIGHT;

    REG_SOUNDCNT_H = SND_OUTPUT_RATIO_100 |
                     DSA_OUTPUT_RATIO_100  |
                     DSA_OUTPUT_TO_BOTH    |
                     DSA_TIMER0            |
                     DSA_FIFO_RESET        |
                     DSB_OUTPUT_RATIO_100  |
                     DSB_OUTPUT_TO_BOTH    |
                     DSB_TIMER1            |
                     DSB_FIFO_RESET;

    setupInterrupts();
    initMusic();

    while (1) {
        oldButtons = buttons;
        buttons = REG_BUTTONS;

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
                // Coming from pause — either quitting to splash or resuming a game level
                if (state == SPLASH) {
                    initSplash();
                } else {
                    // Resuming: reload BG graphics but save/restore all game state
                    int savedX = gus.x;
                    int savedMapY = gus.mapY;
                    int savedYVel = gus.yVel;
                    int savedOG = gus.onGround;
                    int savedJM = gus.jumpMult;
                    int savedCamY = camY;
                    int savedStun = gusStunTimer;
                    int savedWindTimer = windTimer;
                    int savedWindIndex = windIndex;
                    // Save bee state
                    Bee savedBees[NUM_BEES];
                    for (int i = 0; i < NUM_BEES; i++) savedBees[i] = bees[i];
                    // Save cloud state
                    Cloud savedClouds[NUM_CLOUDS];
                    for (int i = 0; i < NUM_CLOUDS; i++) savedClouds[i] = clouds[i];

                    if (state == GAME0) {
                        initGame0();
                    } else if (state == GAME) {
                        initGame();
                    } else if (state == GAME2) {
                        initGame2();
                    }

                    // Restore game state
                    gus.x = savedX;
                    gus.mapY = savedMapY;
                    gus.yVel = savedYVel;
                    gus.onGround = savedOG;
                    gus.jumpMult = savedJM;
                    camY = savedCamY;
                    gusStunTimer = savedStun;
                    windTimer = savedWindTimer;
                    windIndex = savedWindIndex;
                    // Restore bee and cloud state
                    for (int i = 0; i < NUM_BEES; i++) bees[i] = savedBees[i];
                    for (int i = 0; i < NUM_CLOUDS; i++) clouds[i] = savedClouds[i];
                }
            }
        }

        switch (state) {
            case SPLASH:
                if (BUTTON_PRESSED(BUTTON_START)) {
                    state = LEVEL0_START;
                } else if (BUTTON_PRESSED(BUTTON_A)) {
                    state = INSTRUCTIONS;
                }
                break;

            case INSTRUCTIONS:
                if (BUTTON_PRESSED(BUTTON_B)) {
                    state = SPLASH;
                } else if (BUTTON_PRESSED(BUTTON_START)) {
                    state = LEVEL0_START;
                }
                break;

            case LEVEL0_START:
                if (BUTTON_PRESSED(BUTTON_START)) {
                    state = GAME0;
                } else if (BUTTON_PRESSED(BUTTON_SELECT)) {
                    state = SPLASH;
                }
                break;

            case GAME0:
                REG_BG0HOFF = 0;
                REG_BG0VOFF = 0;
                updateGus0(&state);
                hideSprites();
                drawGus(0, gus.x, gus.mapY, getGusAnimState(), !gusFacingLeft, 0);
                DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
                if (BUTTON_PRESSED(BUTTON_B)) state = PAUSE;
                break;

            case LEVEL1_START:
                if (BUTTON_PRESSED(BUTTON_START)) {
                    state = GAME;
                } else if (BUTTON_PRESSED(BUTTON_SELECT)) {
                    state = SPLASH;
                }
                break;

            case GAME:
                updateBees();
                updateGus(&state);
                REG_BG0HOFF = BG_HSCROLL;
                REG_BG0VOFF = camY;
                hideSprites();
                drawBees();
                // Mosaic effect: pixelate Gus when stunned by bee, ramps 4->1 over stun duration
                if (gusStunTimer > 0) {
                    int mosaicSize = 1 + (gusStunTimer * 3 / BEE_STUN_FRAMES);
                    REG_MOSAIC = (((mosaicSize-1) & 0xF) << 8) | (((mosaicSize-1) & 0xF) << 12);
                } else {
                    REG_MOSAIC = 0;  // no mosaic
                }
                drawGus(0, gus.x, gusScreenY(), getGusAnimState(), !gusFacingLeft, gusStunTimer > 0);
                DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
                if (BUTTON_PRESSED(BUTTON_B)) state = PAUSE;
                break;

            case LEVEL2_START:
                if (BUTTON_PRESSED(BUTTON_START)) {
                    state = GAME2;
                } else if (BUTTON_PRESSED(BUTTON_SELECT)) {
                    state = SPLASH;
                }
                break;

            case GAME2:
                updateClouds();
                updateWindTiles();
                updateWinds();
                updateGus(&state);
                REG_BG0HOFF = BG_HSCROLL;
                REG_BG0VOFF = camY;
                hideSprites();
                drawClouds();
                drawWinds();
                // Draw Blake in hot air balloon above the win zone
                {
                    int blakeScreenY = BLAKE_MAP_Y - camY;
                    if (blakeScreenY < SCREENHEIGHT && blakeScreenY > -16) {
                        drawBlake(BLAKE_OAM_SLOT, BLAKE_MAP_X, blakeScreenY);
                    } else {
                        shadowOAM[BLAKE_OAM_SLOT].attr0 = ATTR0_HIDE;
                    }
                }
                // Mosaic effect: pixelate Gus when stunned by bee, ramps 4->1 over stun duration
                if (gusStunTimer > 0) {
                    int mosaicSize = 1 + (gusStunTimer * 3 / BEE_STUN_FRAMES);
                    REG_MOSAIC = (((mosaicSize-1) & 0xF) << 8) | (((mosaicSize-1) & 0xF) << 12);
                } else {
                    REG_MOSAIC = 0;  // no mosaic
                }
                drawGus(0, gus.x, gusScreenY(), getGusAnimState(), !gusFacingLeft, gusStunTimer > 0);
                DMANow(3, shadowOAM, OAM, (128 * sizeof(OBJ_ATTR) / 2) | DMA_16);
                if (BUTTON_PRESSED(BUTTON_B)) state = PAUSE;
                break;

            case PAUSE:
                if (BUTTON_PRESSED(BUTTON_START)) {
                    // Resume, just change state
                    if (currentLevel == 2) {
                        state = GAME2;
                    } else if (currentLevel == 0) {
                        state = GAME0;
                    } else {
                        state = GAME;
                    }
                } else if (BUTTON_PRESSED(BUTTON_SELECT)) {
                    state = SPLASH;
                }
                break;

            case WIN:
                cloudsScrollY--;
                if (cloudsScrollY < 0) cloudsScrollY += CLOUDS_BG_HEIGHT;
                REG_BG1VOFF = cloudsScrollY;
                balloonTimer++;
                if (balloonTimer >= 6) {  // move 1 pixel every 6 frames
                    balloonTimer = 0;
                    // X bounce within +-20px
                    balloonScrollX += balloonDir;
                    if (balloonScrollX >= BALLOON_SCROLL_MAX) {
                        balloonScrollX = BALLOON_SCROLL_MAX;
                        balloonDir = -1;
                    } else if (balloonScrollX <= 0) {
                        balloonScrollX = 0;
                        balloonDir = 1;
                    }
                }
                REG_BG2HOFF = balloonScrollX;
                REG_BG2VOFF = 48;// fixed vertical center

                if (BUTTON_PRESSED(BUTTON_A)) {
                    state = SPLASH;
                }
                break;
        }
        waitForVBlank();
    }
    return 0;
}
// Interrupt setup — enables vblank IRQ to loop background music
void setupInterrupts(void) {
    REG_IME = 0;
    REG_IE |= IRQ_VBLANK;
    REG_DISPSTAT |= DISPSTAT_VBLANK_IRQ;
    REG_INTERRUPT = interruptHandler;
    REG_IME = 1;
}

void interruptHandler(void) {
    REG_IME = 0;

    if (REG_IF & IRQ_VBLANK) {
        if (soundA.isPlaying) {
            soundA.vBlankCount++;
            if (soundA.vBlankCount >= soundA.durationInVBlanks) {
                if (soundA.looping) {
                    playSoundA(soundA.data, soundA.dataLength, soundA.looping);
                } else {
                    soundA.isPlaying = 0;
                    REG_TM0CNT = TIMER_OFF;
                    DMA[1].ctrl = 0;
                }
            }
        }
    }

    REG_IF = REG_IF;
    REG_IME = 1;
}