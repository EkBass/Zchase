[inits]
    ' Window: 20*20 cells at CELL# px fill the 800x800 board; the HUD is a text
    ' bar drawn over the top border row (row 0 is all '#' anyway)
    LET SCREEN_W# 	= 800
    LET SCREEN_H# 	= 800
    LET CELL# 		= 20
    LET MAP_N# 		= 40
    LET FPS# 		= 1000/25

    ' Precomputed colors
    LET BG#         	= RGB(0, 0, 0)
    LET COL_OPEN#   	= RGB(30, 30, 30)
    LET COL_WATER#  	= RGB(30, 80, 200)
    LET COL_WALL#   	= RGB(120, 120, 120)
    LET COL_START#  	= RGB(0, 180, 80)
    LET COL_FINISH# 	= RGB(255, 220, 0)
    LET COL_PLAYER# 	= RGB(255, 255, 255)
    LET COL_Z_DUMB#   	= RGB(230, 40, 40)
    LET COL_Z_SMART#   	= RGB(255, 140, 0)
    LET COL_FOG#    	= RGB(8, 8, 8)
    LET COL_HUD_BG# 	= RGB(0, 0, 0)
    LET COL_HUD#    	= RGB(200, 200, 200)

    DIM map$
    DIM lines$
    DIM zx$, zy$, zt$
    DIM bd$
    DIM qx$, qy$
    DIM mapsJson$
    DIM mapName$
    DIM rt$

    ' Actors / game state
    LET px$, py$
    LET sx$, sy$
    LET fx$, fy$
	
    LET zCount$
    LET moves$
    LET status$ 	= "Reach the finish!"
    LET gameOver$ 	= FALSE
    LET saveFrame$ 	= FALSE
    LET audioState$	= TRUE

    ' Campaign state (menu -> levels -> inter-level card -> win/game over/abandoned)
    LET fastest$ 	= ""
    LET mapCount$
    LET levelIdx$
    LET levelName$ 	= ""
    LET lives$
	
    LET campaignResult$ 	= ""
    LET recordWritten$ 		= FALSE
    LET recordPath$ 		= "maps/maps.json"
	
    LET campStart$, campEnd$, timerRunning$ = FALSE, elapsed$
    LET paused$ = FALSE, pNow$, pWas$ = FALSE
    LET levelCleared$ = FALSE, caught$ = FALSE, levelAdvanced$ = FALSE
    LET zDrawn$, hud$ = "", elapsedSec$ = ""
    LET cardImg$ = "", cardText$ = "", k$ = ""
    LET screenOpen$ = FALSE, errMsg$ = ""

    ' Input (keypress edges, S101) / turn
    LET inDX$, inDY$, inQuit$ = FALSE
    LET tick$

    ' losClear globals (cell coordinates) + internals
    LET losX0$, losY0$, losX1$, losY1$, losOK$ = 1
    LET lx0$, ly0$, lx1$, ly1$
    LET ldx$, ldy$, lsx$, lsy$, lerr$, le2$

    ' canEnter / cellPassable globals
    LET ceMover$ = "", ceFX$, ceFY$, ceX$, ceY$
    LET ceDX$, ceDY$, ceOK$
    LET cpMover$ = "", cpX$, cpY$, cpOK$, cpc$ = ""

    ' zombie AI working vars
    LET zi$, j$, dx$, dy$, d$
    LET bestD$, bestX$, bestY$
    LET vis$, zRemoved$ = 0

    ' BFS working vars
    LET bfsOK$, bfsX$, bfsY$
    LET head$, tail$, bcx$, bcy$
    LET bdx$, bdy$, bnx$, bny$, bdist$
    LET bok1$, bok2$, bBestD$, bBestX$, bBestY$

    ' render working vars
    LET r$, c$, cc$, cell$ = ""
    LET drawn$, visible$, finishDrawn$

    ' loadLevel / loadMaps working vars
    LET raw$ = "", n$, ch$ = "", cnt1$, cnt2$
    LET m$, i$

    ' selftest
    LET selftestMode$ = FALSE
    LET passed$, total$
    LET chkName$ = "", chkOk$ = FALSE, chkValue$ = ""
    LET borderBad$, cornerBlocked$, cornerAllowed$, waterVisited$
    LET snapX$, snapY$, snapMoves$, snapOver$ = FALSE
    LET pauseOK$, tStarted$, written1$, noWrite$
    LET rtLen$, dataEq$, fLos$

	DIM sounds$
		sounds$("intro") 	= LOADSOUND(PRG_ROOT# + "assets\\snd\\Aftermath.mp3")
		sounds$("death") 	= LOADSOUND(PRG_ROOT# + "assets\\snd\\Death.mp3")
		sounds$("passed") 	= LOADSOUND(PRG_ROOT# + "assets\\snd\\Level_passed.mp3")
		sounds$("go") 		= LOADSOUND(PRG_ROOT# + "assets\\snd\\Game_over.mp3")
		
	
	DIM music$
		music$(1) = LOADSOUND(PRG_ROOT# + "assets\\snd\\City_of_the_Disturbed.mp3")
		music$(2) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Closing-In-2_Looping.mp3")
		music$(3) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Zombie-Game.mp3")
		music$(4) = sounds$("intro")
		music$(5) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Horror_ambient.mp3")
		music$(6) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Lost-to-be-found.mp3")
		music$(7) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Halloween.mp3")
		music$(8) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Purple_Cat.mp3")
		music$(9) = LOADSOUND(PRG_ROOT# + "assets\\snd\\Ghosties.mp3")