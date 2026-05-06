#ifndef LEVEL1_GAME_H
#define LEVEL1_GAME_H

// Level 1 (forest): bee system and Gus palette modification

#include "gameState.h"

void initBees(void);
void updateBees(void);
void checkBeeCollision(void);
void drawBees(void);
void setGusPaletteRed(void);
void restoreGusPalette(void);

#endif // LEVEL1_GAME_H
