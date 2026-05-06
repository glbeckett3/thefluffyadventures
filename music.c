/*
 * music.c — looping background music via Direct Sound channel A
 *
 * Calls playSoundA() from digitalSound.c with looping=1.
 * The vblank interruptHandler() in main.c handles restarting
 * the song when soundA.vBlankCount >= soundA.durationInVBlanks.
 */

#include "gba.h"
#include "music.h"
#include "bgMusic.h"
#include "digitalSound.h"

void initMusic(void) {
    playSoundA(bgMusic_data, bgMusic_length, 1);
}

void stopMusic(void) {
    soundA.isPlaying = 0;
    REG_TM0CNT = TIMER_OFF;
    DMA[1].ctrl = 0;
}