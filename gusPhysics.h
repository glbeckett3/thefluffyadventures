#ifndef GUS_PHYSICS_H
#define GUS_PHYSICS_H


// Gus physics, animation, and reset functions

#include "gameState.h"

// Level 2 Gus constants
#define L2_CAM_Y_INITIAL      290
#define L2_GUS_START_X        105
#define L2_GUS_GROUND_MAP_Y   (L2_CAM_Y_INITIAL + 144 - 16)

// Blake OAM position (level 2 win zone)
#define BLAKE_MAP_Y    70
#define BLAKE_MAP_X    190
#define BLAKE_OAM_SLOT 16

int gusScreenY(void);
int getGusAnimState(void);
void resetGus0(void);
void resetGus(void);
void resetGus2(void);
void updateGus0(GAMESTATE *state);
void updateGus(GAMESTATE *state);

#endif // GUS_PHYSICS_H
