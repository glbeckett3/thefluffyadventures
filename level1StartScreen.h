
//{{BLOCK(level1StartScreen)

//======================================================================
//
//	level1StartScreen, 256x256@8, 
//	+ palette 256 entries, not compressed
//	+ 180 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 32x32 
//	Total size: 512 + 11520 + 2048 = 14080
//
//	Time-stamp: 2026-04-24, 13:55:23
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_LEVEL1STARTSCREEN_H
#define GRIT_LEVEL1STARTSCREEN_H

#define level1StartScreenTilesLen 11520
extern const unsigned short level1StartScreenTiles[5760];

#define level1StartScreenMapLen 2048
extern const unsigned short level1StartScreenMap[1024];

#define level1StartScreenPalLen 512
extern const unsigned short level1StartScreenPal[256];

#endif // GRIT_LEVEL1STARTSCREEN_H

//}}BLOCK(level1StartScreen)
