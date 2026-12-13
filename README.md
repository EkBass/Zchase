## ZHASE

## Run Or Die

Win x64

A real-time zombie chase: a campaign of 10 levels on a 40x40 board in an 800x800 window. Run from the zombies, reach the exit, beat the record.

## CONTROLS

MENU: arrow keys + ENTER to choose a button, or move the mouse and click. ESC quits.

## IN GAME:

Arrow keys - 8-direction movement (hold two arrows, e.g. Up+Left, for a diagonal). Diagonals WALL-SLIDE: if the diagonal tile is blocked you still move along the free single axis (horizontal first, then vertical) - e.g. Down+Left with the tile below blocked still moves you left. A straight move into a wall does nothing.

P - pause / resume (the screen keeps rendering, ESC still works) A - sound on/off

ESC - back to the menu (the run is abandoned, no record is saved)


## BLOCK / TILE REFERENCE

The board is made of 40x40 cells. Each cell has a purpose and an in-game color:

\# wall - blocks movement and sight

. open - walkable floor

~ water - you may cross it; zombies never enter it

1 start - your start cell

2 exit - reach it to clear the level

Z zombie - the dumb one (see below)

z zombie - the smart one (see below)

(dark) - unseen cell (fog)

you - the player square, always shown

VISIBILITY: the exit '2' and ALL zombies are always drawn on the map, even through walls and fog. Only the terrain is hidden by fog-of-war (a cell is visible only with a clear straight line from you; walls block sight). The green start '1' is fog-gated, but your white square is always drawn on it anyway.

## THE TWO ZOMBIE TYPES

Z (red): sees you across the whole map - only walls block its sight. When it sees you it greedily steps toward you, and drowns if that step is into water. Otherwise it sometimes wanders randomly.

z (orange): sees you only within 5 squares AND with a clear line of sight; then it follows a shortest path around walls and water. It never enters water and otherwise wanders.

Zombies cannot see you through walls. All zombies move on every tick, even while you stand still. A zombie sharing your cell catches you.


## RULES / CAMPAIGN

10 levels, played in order. Reach the exit to advance to the next level;

clearing level 10 wins the campaign and shows the win screen. Between levels a 5-second card shows the intro image and the level name ('Level n/10 - <name>'). You have 5 lives per campaign. Being caught costs one life and restarts the current level (the timer keeps running). At 0 lives it is GAME OVER and you are back at the menu.

ESC during a level abandons the whole run back to the menu (no record).

## HUD & RECORD

The HUD is one text line over the top of the board: Level n/10 Lives n Time Xs Record Ys

The timer starts when level 1 begins and stops when you reach the exit of level 10. Your best time is saved automatically and shown on the HUD and on the win screen: beat the record and you see NEW RECORD!, otherwise 'Record stands at ... s'.


## COPYRIGHT

This game and all its content is produced by EkBass and it is released with MIT license. Implemented with the BazzBasic interpreter (Win x64)

Images, sounds and other attachments are subject to their respective licenses. You can find more information about these by reading the file credits.txt in the root of the game (credits.txt).

## LINKS

BazzBasic: https://ekbass.github.io/BazzBasic/ GitHub: https://github.com/EkBass/Zchase

https://github.com/EkBass/Zchase https://github.com/EkBass/Zchase
