# The Fluffy Adventures — Milestone 3

## What's Finished

1. **State Machine**
   - Splash: (A → Instructions) or (START → Level 0 Start Screen)
   - Instructions: (B → Splash) or (START → Level 0 Start Screen)
   - Level 0 Start Screen: (SELECT → Splash) or (START → Level 0)
   - Level 0: (B → Pause) or (reach window → Level 1 Start Screen)
   - Level 1 Start Screen: (SELECT → Splash) or (START → Level 1)
   - Level 1: (B → Pause) or (reach top → Level 2 Start Screen)
   - Level 2 Start Screen: (SELECT → Splash) or (START → Level 2)
   - Level 2: (B → Pause) or (reach Blake → WIN)
   - Pause: (START → resume) or (SELECT → Splash)
   - WIN: (A → Splash)

2. **Sprites (5 unique, 2 animated simultaneously)**
   - Gus (animated): stand, walk, jump, fall animations
   - Bee (animated): fly and hit animations
   - Blake: static sprite in hot air balloon
   - Small Cloud: moving platform in level 2
   - Large Cloud: moving platform in level 2

3. **Parallax Backgrounds (WIN state)**
   - BG1: cloudsFly — scrolls upward continuously, loops seamlessly
   - BG2: balloonDogs — bounces slowly left and right at a different speed

4. **Tiled backgrounds** for levels 0, 1, and 2 with collision maps

5. **Palette modification at runtime** — Gus turns red when hit by a bee (direct SPRITE_PAL writes)

6. **Tile/tilemap modification at runtime** — wind gusts appear and disappear in level 2 by writing tile IDs directly into the screenblock

7. **Simultaneous sound**
   - Looping: background music via Direct Sound A (digital)
   - Non-looping: jump sound (analog channel 1) and bee hit sound (analog channel 4), both play simultaneously with music

8. **Cheat** — In level 0, walk to the right side of the bookcase to collect a hidden boost tile. This gives Gus a super jump that persists across all three levels and makes him harder to knock down.

9. **Gameplay fully implemented** across all 3 levels — bees (level 1), moving clouds (level 2), wind gusts (level 2), camera scrolling, bee stun mechanic

## What Still Needs to Be Added

- Nothing

## Known Bugs / Issues / Feedback Wanted

- No known bugs at this time.
- Feedback welcome on anything that feels off with the controls or gameplay feel!

## How to Play / Navigate

- **Left / Right arrows** — move Gus horizontally
- **Up arrow** — jump
- **B** — pause during gameplay
- **START** — begin game from menus / resume from pause
- **SELECT** — return to splash screen
- **A** — confirm / proceed on non-game screens
- All non-gameplay states display on-screen navigation instructions.
- The goal is to climb upward through all 3 levels and reach Blake in the hot air balloon.

## Subjective Requirements
- 3 seperate levels
- different gameplay in all 3 levels
- Complex gameplay in level 3 with clouds and wind
- Mosaic effect on gus in level 2
- complex sprite art and backgrounds
- story-like gameplay
- no bugs

