' ================================================================
'
' Author: EkBass, 2026
' - https://github.com/EkBass
'
' License: MIT
' - https://mit-license.org/
'
' Dev-target: BazzBasic
' - https://github.com/EkBass/BazzBasic
'
' Platform: Win 64
' ================================================================

LET MENU_Y0# 		= 375
LET MENU_Y1# 		= 450
LET MENU_Y2# 		= 525
LET MENU_Y3# 		= 600
LET MENU_HW#    	= 100
LET MENU_HH#     	= 31
LET MENU_SCALE#  	= 0.5
LET MENU_DRAW_X#	= 300
LET MENU_CX#     	= 320

GOTO [menu:moduleEnd]

' ============================================================
[menu:init]
    DIM menuBtn$
    menuBtn$("bg")       = LOADIMAGE(PRG_ROOT# + "assets/img/intro.png")
    menuBtn$("new_game") = LOADIMAGE(PRG_ROOT# + "assets/img/button_new_game.png")
    menuBtn$("music_on") = LOADIMAGE(PRG_ROOT# + "assets/img/button_music_on.png")
    menuBtn$("music_off")= LOADIMAGE(PRG_ROOT# + "assets/img/button_music_off.png")
    menuBtn$("manual")   = LOADIMAGE(PRG_ROOT# + "assets/img/button_manual.png")
    menuBtn$("exit")     = LOADIMAGE(PRG_ROOT# + "assets/img/button_exit.png")

    SCALESHAPE menuBtn$("new_game"),  MENU_SCALE#
    SCALESHAPE menuBtn$("music_on"),  MENU_SCALE#
    SCALESHAPE menuBtn$("music_off"), MENU_SCALE#
    SCALESHAPE menuBtn$("manual"),    MENU_SCALE#
    SCALESHAPE menuBtn$("exit"),      MENU_SCALE#

    LET menuMusic$ = LOADSOUND(PRG_ROOT# + "assets/snd/Halloween.mp3")

    LET menuSel$       = 0
    LET menuDone$      = false
    LET menuAction$    = ""
    LET menuClickCool$ = 0

    


    DIM menuY$
    menuY$(0) = MENU_Y0#
    menuY$(1) = MENU_Y1#
    menuY$(2) = MENU_Y2#
    menuY$(3) = MENU_Y3#
    LET hlCY$ = MENU_Y0#

    ' Mouse
    LET menuMouseX$     = 0
    LET menuMouseY$     = 0
    LET menuMouseLastX$ = -1
    LET menuMouseLastY$ = -1
    LET menuMouseNow$   = 0
    LET menuMouseWas$   = 0
    LET menuHover$      = -1
    LET menuHoverDist$  = 0
    LET mhDist$         = 0
RETURN

' ============================================================
[menu:run]

    LET menuDone$   = false
    LET menuAction$ = ""

    menuMouseWas$ = MOUSELEFT
    menuMouseLastX$ = MOUSEX
    menuMouseLastY$ = MOUSEY

    ' To avoid multiple instances playing at same time
	IF audioState$ = true THEN
		SOUNDSTOPALL
		SLEEP 500
		SOUNDREPEAT(menuMusic$)
	END IF
	
	' When returning from the game to menu, it is better to clear from ESC
	' or game can quit to cli since no one is that fast to release it
	WHILE INKEY = KEY_ESC#
		SLEEP 10
	WEND
	
    WHILE menuDone$ = false
        LET menuKey$ = INKEY

        GOSUB [menu:mouse]

        IF menuKey$ = KEY_UP# THEN
            menuSel$ = menuSel$ - 1
            IF menuSel$ < 0 THEN menuSel$ = 3
        ENDIF
        IF menuKey$ = KEY_DOWN# THEN
            menuSel$ = menuSel$ + 1
            IF menuSel$ > 3 THEN menuSel$ = 0
        ENDIF
        IF menuKey$ = KEY_ENTER# THEN GOSUB [menu:activate]
        IF menuKey$ = KEY_ESC#   THEN menuAction$ = "exit" : menuDone$ = true

        SCREENLOCK ON
			GOSUB [menu:draw]
        SCREENLOCK OFF
        SLEEP 16
    WEND
RETURN

[menu:mouse]
    menuMouseX$ = MOUSEX
    menuMouseY$ = MOUSEY

    menuHover$ = -1
    menuHoverDist$ = MENU_HH# + 1
    IF BETWEEN(menuMouseX$, MENU_DRAW_X#, MENU_DRAW_X# + MENU_HW# * 2) THEN
        FOR mh$ = 0 TO 3
            mhDist$ = ABS(menuMouseY$ - menuY$(mh$))
            IF mhDist$ < menuHoverDist$ THEN
                menuHover$ = mh$
                menuHoverDist$ = mhDist$
            ENDIF
        NEXT mh$
    ENDIF

    IF menuMouseX$ <> menuMouseLastX$ OR menuMouseY$ <> menuMouseLastY$ THEN
        IF menuHover$ <> -1 THEN menuSel$ = menuHover$
        menuMouseLastX$ = menuMouseX$
        menuMouseLastY$ = menuMouseY$
    ENDIF

    menuMouseNow$ = MOUSELEFT
    IF menuMouseNow$ = 1 AND menuMouseWas$ = 0 AND menuHover$ <> -1 THEN
        menuSel$ = menuHover$
        GOSUB [menu:activate]
    ENDIF
    menuMouseWas$ = menuMouseNow$
RETURN


[menu:draw]
    MOVESHAPE menuBtn$("bg"), 0, 0
    DRAWSHAPE menuBtn$("bg")

    MOVESHAPE menuBtn$("new_game"), MENU_DRAW_X#, MENU_Y0# - MENU_HH#
    DRAWSHAPE menuBtn$("new_game")

    IF audioState$ = true THEN
        MOVESHAPE menuBtn$("music_on"),  MENU_DRAW_X#, MENU_Y1# - MENU_HH#
        DRAWSHAPE menuBtn$("music_on")
    ELSE
        MOVESHAPE menuBtn$("music_off"), MENU_DRAW_X#, MENU_Y1# - MENU_HH#
        DRAWSHAPE menuBtn$("music_off")
    ENDIF

    MOVESHAPE menuBtn$("manual"), MENU_DRAW_X#, MENU_Y2# - MENU_HH#
    DRAWSHAPE menuBtn$("manual")

    MOVESHAPE menuBtn$("exit"), MENU_DRAW_X#, MENU_Y3# - MENU_HH#
    DRAWSHAPE menuBtn$("exit")

    ' Highlight selected button
    hlCY$ = menuY$(menuSel$)
    LINE (MENU_DRAW_X# - 2, hlCY$ - MENU_HH# - 2)-(MENU_DRAW_X# + MENU_HW# * 2 + 2, hlCY$ + MENU_HH# + 2), RGB(255,255,103), B

RETURN

' ============================================================
[menu:activate]
    IF menuSel$ = 0 THEN menuAction$ = "new_game" : menuDone$ = true

	' audio on/off
    IF menuSel$ = 1 THEN
        IF audioState$ = true THEN
            audioState$ = false
            SOUNDSTOP(menuMusic$)
        ELSE
            audioState$ = true
            SOUNDREPEAT(menuMusic$)
        ENDIF
    ENDIF

	' manual button
    IF menuSel$ = 2 THEN
        LET temp$ = SHELL("cmd /c start manual.pdf")
    ENDIF

	' exit button
    IF menuSel$ = 3 THEN
		GOSUB [menu:cleanup]
		END
	END IF
RETURN

' ============================================================
[menu:cleanup]
    SOUNDSTOP(menuMusic$)
	
	' killing the game would clear memory, so this is more for a habbit
    REMOVESHAPE menuBtn$("bg")
    REMOVESHAPE menuBtn$("new_game")
    REMOVESHAPE menuBtn$("music_on")
    REMOVESHAPE menuBtn$("music_off")
    REMOVESHAPE menuBtn$("manual")
    REMOVESHAPE menuBtn$("exit")
    DELARRAY menuBtn$
    DELARRAY menuY$

    LOADFONT
RETURN

' ============================================================
[menu:moduleEnd]
