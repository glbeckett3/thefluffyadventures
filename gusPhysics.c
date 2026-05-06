#include "gusPhysics.h"
#include "drawSprites.h"
#include "level0Map.h"
#include "level1Map.h"
#include "level2Map.h"
#include "spriteSheet.h"
#include "level1Game.h"
#include "level2Game.h"
#include "analogSound.h"

// Convert Gus map Y to screen Y using current camY
int gusScreenY(void) {
    return gus.mapY - camY;
}

// Returns the correct Gus animation state based on physics
int getGusAnimState(void) {
    if (gus.yVel < 0) return GUS_ANIM_JUMP;
    if (gus.yVel > 0) return GUS_ANIM_FALL;
    // On ground: alternate STAND and WALK every 8 frames while moving
    if (BUTTON_HELD(BUTTON_LEFT) || BUTTON_HELD(BUTTON_RIGHT)) {
        return ((gusAnimFrame / 8) % 2 == 0) ? GUS_ANIM_STAND : GUS_ANIM_WALK;
    }
    return GUS_ANIM_STAND;
}

void resetGus0(void) {
    gusFacingLeft = 0;
    gus.x = 30;
    gus.mapY = 118 - GUS_HEIGHT;  // bottom-left, feet just above the floor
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
    gus.x = GUS_START_X;
    gus.mapY = GUS_GROUND_MAP_Y;
    gus.yVel = 0;
    gus.onGround = 1;
    // jumpMult not reset — persists if cheat was obtained
    camY = CAM_Y_INITIAL;
    currentLevel = 1;
    initBees();
}

void resetGus2(void) {
    gusFacingLeft = 0;
    gus.x = L2_GUS_START_X;
    gus.mapY = L2_GUS_GROUND_MAP_Y;
    gus.yVel = 0;
    gus.onGround = 1;
    // jumpMult not reset — persists if cheat was obtained
    camY = L2_CAM_Y_INITIAL;
    currentLevel = 2;
    gusStunTimer = 0;
    initClouds();
}

void updateGus0(GAMESTATE *state) {
    // Horizontal movement
    if (BUTTON_HELD(BUTTON_LEFT)) {
        gusFacingLeft = 1;
        gus.x -= GUS_SPEED;
        if (gus.x < 0) gus.x = 0;
        if (collisionAtScreen(gus.x, gus.mapY + GUS_HEIGHT/2) == COL_WALL)
            gus.x += GUS_SPEED;
    }
    if (BUTTON_HELD(BUTTON_RIGHT)) {
        gusFacingLeft = 0;
        gus.x += GUS_SPEED;
        if (gus.x > SCREENWIDTH - GUS_WIDTH) gus.x = SCREENWIDTH - GUS_WIDTH;
        if (collisionAtScreen(gus.x + GUS_WIDTH - 1, gus.mapY + GUS_HEIGHT/2) == COL_WALL)
            gus.x -= GUS_SPEED;
    }

    // Jump (-4 for level 0 only, multiplied by jumpMult if cheat active)
    if (BUTTON_PRESSED(BUTTON_UP) && gus.onGround) {
        gus.yVel = -4 * gus.jumpMult;
        gus.onGround = 0;
        playAnalogSound(14);  // "Whoop" — quick upward sweep jump sound
    }

    // Update animation frame and facing direction
    gusAnimFrame++;
    if (BUTTON_HELD(BUTTON_LEFT))gusFacingLeft = 1;
    if (BUTTON_HELD(BUTTON_RIGHT)) gusFacingLeft = 0;

    // Gravity (every 3rd frame)
    gravityFrame++;
    if (gravityFrame >= 3) { gravityFrame = 0; gus.yVel += GRAVITY; }
    gus.mapY += gus.yVel;

    // Screen bounds
    if (gus.mapY < 0) { gus.mapY = 0; gus.yVel = 0; }
    if (gus.mapY >= SCREENHEIGHT - GUS_HEIGHT) {
        gus.mapY = SCREENHEIGHT - GUS_HEIGHT;
        gus.yVel = 0;
        gus.onGround = 1;
    }

    // Foot collision
    int sY = gus.mapY;
    int feetOnWall =
        collisionAtScreen(gus.x, sY + GUS_HEIGHT) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH/2, sY + GUS_HEIGHT) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH - 1, sY + GUS_HEIGHT) == COL_WALL;

    if (feetOnWall) {
        if (gus.yVel >= 0) {
            while ((collisionAtScreen(gus.x, gus.mapY + GUS_HEIGHT) == COL_WALL ||
                    collisionAtScreen(gus.x + GUS_WIDTH/2, gus.mapY + GUS_HEIGHT) == COL_WALL ||
                    collisionAtScreen(gus.x + GUS_WIDTH - 1, gus.mapY + GUS_HEIGHT) == COL_WALL)
                   && gus.mapY > 0) {
                gus.mapY--;
            }
            gus.yVel = 0;
        }
        gus.onGround = 1;
    } else if (gus.yVel != 0) {
        gus.onGround = 0;
    }

    // Head bump
    if (collisionAtScreen(gus.x, sY) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH - 1, sY) == COL_WALL) {
        if (gus.yVel < 0) gus.yVel = 0;
    }

    // Cheat: red tile gives persistent jump boost across all levels
    if (collisionAtScreen(gus.x + GUS_WIDTH/2, gus.mapY + GUS_HEIGHT/2) == COL_BOOST) {
        gus.jumpMult = 3;
    }
    // Win
    if (collisionAtScreen(gus.x + GUS_WIDTH/2, gus.mapY + GUS_HEIGHT/2) == COL_WIN ||
        collisionAtScreen(gus.x + GUS_WIDTH/2, gus.mapY) == COL_WIN) {
        *state = LEVEL1_START;
    }
}

void updateGus(GAMESTATE *state) {
    int sY = gusScreenY();
 
    // Horizontal movement (blocked while bee-stunned)
    if (gusStunTimer == 0) {
    if (BUTTON_HELD(BUTTON_LEFT)) {
        gus.x -= GUS_SPEED;
        if (gus.x < 0) gus.x = 0;
        if (collisionAtScreen(gus.x, sY + GUS_HEIGHT/2) == COL_WALL) {
            gus.x += GUS_SPEED;
        }
    }
    if (BUTTON_HELD(BUTTON_RIGHT)) {
        gus.x += GUS_SPEED;
        if (gus.x > SCREENWIDTH - GUS_WIDTH) gus.x = SCREENWIDTH - GUS_WIDTH;
        if (collisionAtScreen(gus.x + GUS_WIDTH - 1, sY + GUS_HEIGHT/2) == COL_WALL) {
            gus.x -= GUS_SPEED;
        }
    }
 
    } // end stun guard
 
    //  Bee collision (level 1 only)
    if (currentLevel == 1) {
        checkBeeCollision();
    }
 
    // Jump (blocked while bee-stunned)
    if (gusStunTimer == 0) {
        if (BUTTON_PRESSED(BUTTON_UP) && gus.onGround) {
            int jumpVel = (currentLevel == 2) ? -7 : GUS_JUMP_VEL;
            // When cheat active, add a fixed boost instead of multiplying
            if (gus.jumpMult > 1) {
                int boost = (currentLevel == 2) ? 2 : 3;
                gus.yVel = jumpVel - boost;
            } else {
                gus.yVel = jumpVel;
            }
            gus.onGround = 0;
            playAnalogSound(14);  // "Whoop" — quick upward sweep jump sound
            // jumpMult not reset after jump — persists until new level (resetGus0 resets it)
        }
    }
 
    // Gravity + vertical movement
    gusAnimFrame++;
    beeAnimFrame++;
    if (BUTTON_HELD(BUTTON_LEFT))  gusFacingLeft = 1;
    if (BUTTON_HELD(BUTTON_RIGHT)) gusFacingLeft = 0;
    gravityFrame++;
    if (gravityFrame >= 3) {
        gravityFrame = 0;
        gus.yVel += GRAVITY;
    }
    gus.mapY += gus.yVel;
 
    // Hard floor
    if (gus.mapY >= camY + 144) {
        gus.mapY = camY + 144;
        gus.yVel = 0;
        gus.onGround = 1;
    }
 
    // Recalculate screen Y after vertical move
    sY = gusScreenY();
 
    // Cloud platform collision (level 2 only)
    if (currentLevel == 2) {
        checkCloudCollision();
    }
 
    // White wall below feet
    if (collisionAtScreen(gus.x, gus.mapY - camY + GUS_HEIGHT) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH/2, gus.mapY - camY + GUS_HEIGHT) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH - 1,gus.mapY - camY + GUS_HEIGHT) == COL_WALL) {
        if (gus.yVel > 0) {
            gus.mapY -= gus.yVel;
            gus.yVel = 0;
            gus.onGround = 1;
        }
    }
 
    // White wall above head
    if (collisionAtScreen(gus.x, gus.mapY - camY) == COL_WALL ||
        collisionAtScreen(gus.x + GUS_WIDTH - 1, gus.mapY - camY) == COL_WALL) {
        if (gus.yVel < 0) {
            gus.yVel = 0;
        }
    }
 
    // Camera scrolling
    int desiredCamY = gus.mapY - SCREEN_CENTER_Y;
    if (desiredCamY < 0) desiredCamY = 0;
    if (desiredCamY > CAM_Y_INITIAL) desiredCamY = CAM_Y_INITIAL;
    camY = desiredCamY;
 
    // Trigger tiles
    int cx = gus.x + GUS_WIDTH / 2;
    int cy = (gus.mapY - camY) + GUS_HEIGHT / 2;
    int tile = collisionAtScreen(cx, cy);
 
    if (tile == COL_BOOST) {
        gus.jumpMult = 2;
    }
    if (tile == COL_WIN) {
        if (currentLevel == 1) {
            *state = LEVEL2_START;
        } else {
            *state = WIN;
        }
        return;
    }
}