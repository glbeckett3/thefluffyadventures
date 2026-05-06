# 0 "music.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "music.c"
# 9 "music.c"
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
# 10 "music.c" 2
# 1 "music.h" 1
# 10 "music.h"
void initMusic(void);
void stopMusic(void);
# 11 "music.c" 2
# 1 "bgMusic.h" 1


extern const unsigned int bgMusic_sampleRate;
extern const unsigned int bgMusic_length;
extern const signed char bgMusic_data[];
# 12 "music.c" 2
# 1 "digitalSound.h" 1



void setupSounds();
void playSoundA(const signed char* sound, int length, int loops);
void playSoundB(const signed char* sound, int length, int loops);

void pauseSounds();
void unpauseSounds();
void stopSounds();
# 49 "digitalSound.h"
typedef struct{
    const signed char* data;
    int dataLength;
    int isPlaying;
    int looping;
    int durationInVBlanks;
    int vBlankCount;
} SOUND;

extern SOUND soundA;
extern SOUND soundB;
# 13 "music.c" 2

void initMusic(void) {
    playSoundA(bgMusic_data, bgMusic_length, 1);
}

void stopMusic(void) {
    soundA.isPlaying = 0;
    *(volatile unsigned short*)0x4000102 = (0<<7);
    ((DMAChannel*)0x040000B0)[1].ctrl = 0;
}
