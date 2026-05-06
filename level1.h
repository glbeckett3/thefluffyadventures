
//{{BLOCK(level1)

//======================================================================
//
//	level1, 256x512@4, 
//	+ palette 256 entries, not compressed
//	+ 1110 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 32x64 
//	Total size: 512 + 35520 + 4096 = 40128
//
//	Time-stamp: 2026-03-30, 20:47:30
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_LEVEL1_H
#define GRIT_LEVEL1_H

#define level1TilesLen 35520
extern const unsigned short level1Tiles[17760];

#define level1MapLen 4096
extern const unsigned short level1Map[2048];

#define level1PalLen 512
extern const unsigned short level1Pal[256];

#endif // GRIT_LEVEL1_H

//}}BLOCK(level1)
