#ifndef MUSIC_H
#define MUSIC_H

// -----------------------------------------------------------------------
// Background music player using Direct Sound channel A
// Uses Timer 0 to clock the sample rate and Timer 1 overflow interrupt
// to refill the DMA from the circular buffer, enabling seamless looping.
// -----------------------------------------------------------------------

void initMusic(void);
void stopMusic(void);

#endif // MUSIC_H
