.686
;.xmm
.model flat,stdcall
option casemap:none

;BP_COMPATIBILITY_W9X		EQU <1>
BP_ERROR_PASS				EQU <1>
BP_INTERPOLATION_DYNAMIC	EQU <1>
;BP_USE_SSE					EQU <1>
;BP_IMPORTERS_VERBOSE	EQU <1>
;BP_FORCE_MANUAL_TEXTURE		EQU <1>
;BP_PAINT_LOOP				EQU <1>
IFDEF MODE_DEBUG
	ECHO Compiling MASMZE-BP3D in debug mode.
	;BP_TRACEABLE_HEAP EQU <1>
	BP_EXPORT_NAMES EQU <1>
	PROC_TRACE			EQU <1>
	PROC_TRACE_ALL		EQU <1>
	PROC_TRACE_FPU		EQU <1>
	PROC_TRACE_STACK	EQU <1>
	;PROC_TRACE_TIME		EQU <1>
ENDIF

TraceFiles TEXTEQU <!<\
						;scripts\Vague.asm,\
					!>>
include scripts\ProcTrace.asm
include ..\BoilPlate3D\src\BP3D.asm

IFDEF BP_COMPATIBILITY_W9X
	ECHO Compiling MASMZE-BP3D with W9X compatibility flag.
	MOUSE_RAW EQU 0
	JOYSTICK_RAW EQU BP_IF_JOYSTICK
ELSE
	MOUSE_RAW EQU BP_IF_RAW_MOUSE
	JOYSTICK_RAW EQU BP_IF_RAW_JOYSTICK
ENDIF

IFDEF BP_WININC
	includelib advapi32.lib
	include include\stdlib.inc
	includelib msvcrt.lib
	
	include include\winsock2.inc
	includelib ws2_32.lib
ELSEIFNDEF BP_CUSTOM_INCLUDES
	include include\advapi32.inc
	includelib advapi32.lib
	include include\msvcrt.inc
	includelib msvcrt.lib
	
	include include\ws2_32.inc
	includelib ws2_32.lib
	
	include include\masm32.inc
	includelib masm32.lib
	include macros\macros.asm
ENDIF

include ..\BoilPlate3D\src\BP3DArrays.inc
include ..\BoilPlate3D\src\BP3DMaths.inc
include ..\BoilPlate3D\src\BP3DVectors.inc
include ..\BoilPlate3D\src\BP3DAssets.inc
include ..\BoilPlate3D\src\BP3DGLPlus.inc
include ..\BoilPlate3D\src\BP3DText.inc

AL_ALEXT_PROTOTYPES	EQU <1>
include lib\soft_oal.inc
includelib lib\soft_oal.lib
include lib\stb_vorbis.inc
includelib lib\stb_vorbis.lib

; ----- Miscellaneous helper macros -----
;   Define a series of symbolic EQUs with incrementing numeric constants.
ENUM MACRO vargs:VARARG
	LOCAL idx_
	idx_=0
	FOR varg,<vargs>
		varg EQU idx_
		idx_ = idx_+1
	ENDM
ENDM
;   MASM32 treats macro arguments as a single 255-char string. This is a split
; ENUM macro to accommodate for that bullshit.
ENUML MACRO start
	IFNDEF enumlval_
		PUBLIC enumlval_
	ENDIF
	IFB <start>
		enumlval_ = 0
	ELSE
		enumlval_ = start
	ENDIF
ENDM

E MACRO earg:REQ
	earg EQU enumlval_
	enumlval_ = enumlval_ +1
ENDM

IFNDEF print
	;   Blank print macro cuz I can't bother to rewrite it for full 
	; compatibility with MASM's print macro.
	print MACRO Dummy:VARARG
	ENDM
ENDIF
IFNDEF real4$
	; msvcrt cheats to replace macros (they use it anyway I think)
	real4$ MACRO FlVal:REQ
		LOCAL localDbl, localStr
		.DATA
			localStr DB 16 DUP (0)
		.DATA?
			localDbl REAL8 ?
		.CODE
		IF (OPATTR FlVal) AND 00010000b	; Register
			push FlVal
			fld REAL4 PTR [psp]
			add psp, SIZEOF BPPtr
		ELSE
			fld FlVal
		ENDIF
		fstp localDbl
		IFDEF _gcvt	; WinInc
			invoke _gcvt, localDbl, 7, ADDR localStr
		ELSE		; MASM
			invoke crt__gcvt, localDbl, 7, ADDR localStr
		ENDIF
		EXITM pax
	ENDM
ENDIF
IFNDEF rv
	rv MACRO ProcName:REQ, Args:VARARG
		LOCAL procCall
		procCall EQU <invoke ProcName>
		FOR var,<Args>
			procCall CATSTR procCall,<, var>
		ENDM
		procCall
		EXITM <pax>
	ENDM
ENDIF
IFNDEF str$
	str$ MACRO IntVal:REQ
		LOCAL localStr
		.DATA
			localStr DB 11 DUP (0)
		.CODE
		IFDEF _ltoa	; WinInc
			invoke _ltoa, IntVal, ADDR localStr, 10
		ELSE		; MASM
			invoke crt__ltoa, IntVal, ADDR localStr, 10
		ENDIF
		;   MASM's macro returns ADDR here, sdword returns something useable
		; instead. Fuck you MASM.
		EXITM <pax>
	ENDM
	sdword$ MACRO IntVal:REQ
		EXITM <str$(IntVal)>
	ENDM
ENDIF
IFNDEF SWITCH
	swCases	= 0
	SWITCH MACRO VarName:REQ
		mov pax, VarName
		swCases = 0
	ENDM
	CASE MACRO Args:VARARG
		LOCAL stat, argc
		argc = 0
		stat TEXTEQU <>
		FOR var,<Args>
			IF argc EQ 1
				stat CATSTR stat, < || >
			ENDIF
			stat CATSTR stat, <pax == var>
			argc = 1
		ENDM
		IF swCases EQ 0
			.IF stat
			swCases = 1
		ELSE
			.ELSEIF stat
		ENDIF
	ENDM
	DEFAULT MACRO
		.ELSE
	ENDM
	ENDSW MACRO
		.ENDIF
	ENDM
ENDIF
IFNDEF ubyte$
	ubyte$ MACRO ByteVal:REQ
		movzx pax, ByteVal
		EXITM <str$(pax)>
	ENDM
ENDIF

mbm MACRO m1, m2
	mov al, m2
	mov m1, al
ENDM

pushb MACRO m1
	;movzx pax, m1
	mov al, m1
	push pax
ENDM

popb MACRO m1
	pop pax
	mov m1, al
ENDM

;   Implicit call a function identifier with VARARG arguments.
vinvoke MACRO ProcName:REQ, args:VARARG
	LOCAL txt, arg, adr
	txt TEXTEQU <>
	%FOR arg, <args>
		txt CATSTR <arg>, <,>, txt
	ENDM
	adr SIZESTR txt
	txt SUBSTR txt, 1, adr-1
	
	%FOR var, <txt>
		adr INSTR <var>,<ADDR>
		IF adr
			the@adr SUBSTR <var>,adr+5
			lea pax, the@adr
			the@arg EQU pax
		ELSE
			the@arg EQU var
		ENDIF
		push the@arg
	ENDM
	call ProcName
ENDM

vrv MACRO ProcName:REQ, Args:VARARG
	vinvoke ProcName, Args
	EXITM <pax>
ENDM

;   Simple MASM SADD replacement. Declares a string and returns OFFSET in pax.
;   qStr:String - quoted string.
s MACRO qStr:REQ
	LOCAL strDb
	.DATA
		strDb DB qStr,0
	.CODE
	EXITM <OFFSET strDb>
ENDM

;   Make the argument into a string (for preprocessor @ data).
stringify MACRO arg
    LOCAL foo
    foo CATSTR <'>,arg,<'>
    EXITM foo
ENDM

.CONST
FLT_1	EQU 1065353216
ENUM	BIND_NONE, \
		BIND_KEY_MOUSE, \
		BIND_JOYSTICK

AppName 	DB "MASMZE-3D", 0	; App name & caption
IFNDEF VER_STRING
	VER_STRING TEXTEQU <"MANUAL BUILD">
ENDIF
AppVersion	DB VER_STRING, 0
AsmTime		DB "Assembly time: ", stringify(@Date), 32, stringify(@Time), \
13, 10, 0

clAmbient	REAL4 0.2, 0.2, 0.2, 1.0
clSky		REAL4 0.24, 0.24, 0.22, 1.0
clSkyBorder	REAL4 0.09, 0.09, 0.07, 1.0

FogMinLn	REAL4 4.605170186	; -ln(0.01), when GL_EXP

MenuLight	Vector3 <0.0, -8.0, -2.2>

.DATA
; ----- Forms, form creation -----
FARB	BPForm <>		; Dummy form to load wgl functions and init ARB ext
FMain	BPForm <>		; Main form

; To check for MSAA options
ARBPixelAttribs DWORD \	
	2001h, GL_TRUE, \	; WGL_DRAW_TO_WINDOW_ARB = true
	2010h, GL_TRUE, \	; WGL_SUPPORT_OPENGL_ARB = true
	2011h, GL_TRUE, \	; WGL_DOUBLE_BUFFER_ARB = true
	2013h, 202Bh, \		; WGL_PIXEL_TYPE_ARB = WGL_TYPE_RGBA_ARB
	2014h, 24, \		; WGL_COLOR_BITS_ARB = 24
	2022h, 24, \		; WGL_DEPTH_BITS_ARB = 24
	2023h, 1, \			; WGL_STENCIL_BITS_ARB = 1
0		

; Pixel attributes to apply MSAA
ARBPixelAttribsMSAA DWORD \	
	2001h, GL_TRUE, \	; WGL_DRAW_TO_WINDOW_ARB = true
	2010h, GL_TRUE, \	; WGL_SUPPORT_OPENGL_ARB = true
	2011h, GL_TRUE, \	; WGL_DOUBLE_BUFFER_ARB = true
	2013h, 202Bh, \		; WGL_PIXEL_TYPE_ARB = WGL_TYPE_RGBA_ARB
	2014h, 24, \		; WGL_COLOR_BITS_ARB = 24
	2022h, 24, \		; WGL_DEPTH_BITS_ARB = 24
	2023h, 1, \			; WGL_STENCIL_BITS_ARB = 1
	2041h, 1, \			; WGL_SAMPLE_BUFFERS_ARB = 1 (multisample)
	2042h, 0, \			; WGL_SAMPLES_ARB = 0
0		

; ----- INPUT -----
Keys BPBool 256 DUP (0)
LastInput BPPtr 0
LastInputTimer REAL4 0.0, 0.0
LastInputTimes REAL4 0.25, 0.04

; Input binds
IBUp		BPPtr "W"
IBDown		BPPtr "S"
IBLeft		BPPtr "A"
IBRight		BPPtr "D"
IBLookUp	BPPtr VK_UP
IBLookDown	BPPtr VK_DOWN
IBLookLeft	BPPtr VK_LEFT
IBLookRight	BPPtr VK_RIGHT
IBCrouch	BPPtr VK_CONTROL
IBGlyph		BPPtr "G"
IBAction	BPPtr VK_SPACE
IBConfirm	BPPtr "E"

IBMenu		BPPtr VK_ESCAPE
IBUIUp		BPPtr VK_UP
IBUIDown	BPPtr VK_DOWN
IBUILeft	BPPtr VK_LEFT
IBUIRight	BPPtr VK_RIGHT
IBUIConfirm	BPPtr VK_RETURN

IBPlayers	BPPtr VK_TAB
IBPowerup	BPPtr VK_SHIFT

; Gamepad axes
GAMEPAD_NEG		EQU 128
GAMEPAD_LS_H	EQU 64
GAMEPAD_LS_V	EQU 65
GAMEPAD_RS_H	EQU 66
GAMEPAD_RS_V	EQU 67
GAMEPAD_TRIG_L	EQU 68
GAMEPAD_TRIG_R	EQU 68 or GAMEPAD_NEG

; Joystick binds
JBUp		BPPtr GAMEPAD_LS_V or GAMEPAD_NEG
JBDown		BPPtr GAMEPAD_LS_V
JBLeft		BPPtr GAMEPAD_LS_H or GAMEPAD_NEG
JBRight		BPPtr GAMEPAD_LS_H
JBLookUp	BPPtr GAMEPAD_RS_V or GAMEPAD_NEG
JBLookDown	BPPtr GAMEPAD_RS_V
JBLookLeft	BPPtr GAMEPAD_RS_H or GAMEPAD_NEG
JBLookRight	BPPtr GAMEPAD_RS_H
JBCrouch	BPPtr 4
JBGlyph		BPPtr 0
JBAction	BPPtr 1
JBConfirm	BPPtr 8

JBPlayers	BPPtr 3
JBPowerup	BPPtr 2

JBMenu		BPPtr 9
JBCancel	BPPtr 2
JBUIUp		BPPtr BP_JOY_DPAD_UP
JBUIDown	BPPtr BP_JOY_DPAD_DOWN
JBUILeft	BPPtr BP_JOY_DPAD_LEFT
JBUIRight	BPPtr BP_JOY_DPAD_RIGHT
JBUIConfirm	BPPtr 1

ENUM \
	INPUT_KEYBOARD_MOUSE, \
	INPUT_JOYSTICK
InputMethod BPEnum INPUT_KEYBOARD_MOUSE

InputAxes				REAL4 0.0, 0.0, 0.0, 0.0,	0.0, 0.0, 0.0, 0.0
InputLook				Vector2 <0.0, 0.0>
InputMovement			Vector2 <0.0, 0.0>
InputMovementClamped	Vector2 <0.0, 0.0>
InputCrouch				BPPtr FALSE
InputGlyph				BPPtr FALSE
InputAction				BPPtr FALSE
InputConfirm			BPPtr FALSE

InputMenu				BPPtr FALSE
InputUIUp				BPPtr FALSE
InputUIDown				BPPtr FALSE
InputUILeft				BPPtr FALSE
InputUIRight			BPPtr FALSE
InputUIConfirm			BPPtr FALSE
InputUIConfirmT			BPPtr FALSE

InputPlayers			BPPtr FALSE
InputPowerup			BPPtr FALSE

CapsLock		BPBool FALSE
ClearBuffers	BPBool TRUE
FogDensity		REAL4 0.5, 0.0	; Current, previous
FogEndDist		REAL4 ?
FogEndDistSqr	REAL4 ?

DrawWireframe	BPBool FALSE
FreezeTime		BPBool FALSE
Textureless		BPBool FALSE

PollProcPtr		BPPtr (-1)
PollProcStack	BPPtr 8 dup (0)

poll MACRO ProcPtr:REQ
	inc PollProcPtr
	mov pax, PollProcPtr
	mov PollProcStack[pax*SIZEOF BPPtr], OFFSET ProcPtr
ENDM

ENUM	\
		GAME_STATE_MENU, \
		GAME_STATE_GAME, \
		GAME_STATE_LOBBY
GameState		DWORD GAME_STATE_MENU

GAME_COMPLETE_WASTELAND	EQU 1
GAME_COMPLETE_CROA		EQU 2
GAME_COMPLETE_SPLASH	EQU 4
GameComplete	BPEnum 0
GAME_TIP_PLACE_GLYPH	EQU 1
GAME_TIP_CROUCH			EQU 2
GAME_TIP_MULTIPLAYER	EQU 4
GAME_TIP_GAMMA_DISC		EQU 8
GameTips		BPEnum 0

.DATA?
delta2		REAL4 ?
delta10		REAL4 ?
delta20		REAL4 ?
deltaFixed	REAL4 ?
FPS			REAL4 ?

HasSave		BPBool ?

XInput BPBool ?

; Screen stuffs
ScreenHalf	Vector2 <?, ?>
ScreenSizeF	Vector2 <?, ?>
ScreenMode	BPEnum ?

; ----- WGL extended functions -----
wglChoosePixelFormatARB			BPPtr ?
wglGetPixelFormatAttribivARB	BPPtr ?
wglSwapIntervalEXT				BPPtr ?

MAZE_AIRLOCKS_MAX	EQU 5
include scripts\NetCode.inc

AUDIO_OPENAL	EQU <1>
include scripts\SndUtils.asm
VAGUE_MAX	EQU 8
include scripts\Resources.asm

include scripts\HeapStack.asm

include scripts\FX.asm
include scripts\Collide.asm
PARTICLES_DOT_CULL	EQU <1>
include scripts\Particles.asm
include scripts\Maze.asm

include scripts\Player.asm

include scripts\EBD.asm
include scripts\HBD.asm
include scripts\HDL.asm
include scripts\Kubale.asm
include scripts\Shilbrik.asm
include scripts\Vague.asm
include scripts\Vebra.asm
include scripts\Virdya.asm
include scripts\WBBK.asm
include scripts\Wmblyk.asm

SAVEGAME_REG	EQU <1>
include scripts\Settings.asm
include scripts\UI.asm

include scripts\NetCode.asm
.CODE

GPadParse PROTO :BPPtr

CreateScene PROC EXPORT
	call Plr_Create
	call Maze_Create
	call Kubale_Create
	call Shilbrik_Create
	call Vague_Create
	call Virdya_Create
	call Wmblyk_Create
	ret
CreateScene ENDP

DrawMenuScene PROC EXPORT
	LOCAL flVal:REAL4
	
	invoke glDisable, GL_LIGHTING
	invoke glBindTexture, GL_TEXTURE_2D, 0
	call glPushMatrix
	invoke glTranslatef, 0, 0, f(1)
	invoke glRotatef, f(-90), f(1), 0, 0
	invoke glRotatef, timeStart, 0, f(1), 0
	;invoke glScalef, f(2), f(2), f(2)
	invoke glCallList, MdlSigil[0]
	fld timeStart
	fmul f(2)
	fchs
	sub psp, SIZEOF BPPtr
	fstp REAL4 PTR [psp]
	pop eax
	invoke glRotatef, eax, 0, f(1), 0
	invoke glCallList, MdlSigil[4]
	call glPopMatrix
	invoke glEnable, GL_LIGHTING
	
	.IF (GameComplete & GAME_COMPLETE_CROA)
		invoke glBindTexture, GL_TEXTURE_2D, TexCroa
		invoke glEnable, GL_ALPHA_TEST
		
		call glPushMatrix
		fld FMain.Aspect
		fadd f(0.6)
		fstp flVal
		invoke glTranslatef, flVal, f(-1.2), f(2)
		invoke glRotatef, f(30), 0, f(1), 0
		invoke glCallList, MdlTorlagg
		call glPopMatrix
		
		call glPushMatrix
		or flVal, FLT_NEG
		invoke glTranslatef, flVal, f(-1.2), f(2)
		invoke glRotatef, f(-30), 0, f(1), 0
		invoke glCallList, MdlNeqaotor
		call glPopMatrix
		
		invoke glDisable, GL_ALPHA_TEST
	.ENDIF
	ret
DrawMenuScene ENDP

DrawScene PROC EXPORT
	.IF (DrawWireframe) || (Textureless)
		.IF (DrawWireframe)
			invoke glPolygonMode, GL_FRONT_AND_BACK, GL_LINE
		.ENDIF
		invoke glDisable, GL_TEXTURE_2D
	.ENDIF
	.IF (WBBK)
		invoke glDisable, GL_FOG
	.ENDIF
	call Maze_Draw
	.IF (WBBK)
		invoke glEnable, GL_FOG
	.ENDIF
	.IF (DrawWireframe)
		invoke glDisable, GL_LIGHTING
		invoke glDisable, GL_FOG
		invoke glColor3fv, ADDR clRed
	.ENDIF
	.IF (EBD)
		call EBD_Draw
	.ENDIF
	.IF (HBD)
		call HBD_Draw
	.ENDIF
	.IF (HDL)
		call HDL_Draw
	.ENDIF
	.IF (Kubale)
		call Kubale_Draw
	.ENDIF
	.IF (Shilbrik)
		call Shilbrik_Draw
	.ENDIF
	.IF (Vebra)
		call Vebra_Draw
	.ENDIF
	.IF (Virdya)
		call Virdya_Draw
	.ENDIF
	.IF (WBBK)
		call WBBK_Draw
	.ENDIF
	.IF (Wmblyk)
		call Wmblyk_Draw
	.ENDIF
	.IF (NetSock)
		call Net_Draw
	.ENDIF
	.IF (VagueCount)
		call Vague_Draw
	.ENDIF
	call Plr_Draw
	
	.IF (GameState == GAME_STATE_MENU) && (UIMenuSplash >= 2)
		call DrawMenuScene
	.ENDIF
	.IF (DrawWireframe) || (Textureless)
		.IF (DrawWireframe)
			invoke glPolygonMode, GL_FRONT_AND_BACK, GL_FILL
			invoke glEnable, GL_FOG
			invoke glEnable, GL_LIGHTING
			invoke glColor3fv, ADDR clWhite
		.ENDIF
		invoke glEnable, GL_TEXTURE_2D
	.ENDIF
	
	ret
DrawScene ENDP

FixedScene PROC EXPORT
	fld bpFixedInterval
	fmul deltaScale
	fstp deltaFixed
	call Maze_Fixed
	.IF (VagueCount)
		call Vague_Fixed
	.ENDIF
	.IF (Virdya)
		call Virdya_Fixed
	.ENDIF
	.IF (NetSock)
		call Net_Fixed
	.ENDIF
	ret
FixedScene ENDP

;   Game initialize (everything already loaded in)
GameInit PROC EXPORT
	mov UIState, UI_STATE_GAME
	mov deltaScale, FLT_1
	mov UIFadeCallback, 0
	
	invoke Vector3Copy, ADDR CamLightPos, ADDR Vector3Zero
	
	print "Finished game object initialization.", 13, 10
	
	call CreateScene
	
	bpMEM32 ListParticle, MdlParticle
	
	poll LockMouse
	
	.IF (NetSock)
		mov NetScore, 0
		mov NetUIScoreL, 0
	.ENDIF
	ret
GameInit ENDP

GameStart PROC EXPORT
	mov PlrCanControl, TRUE
	mov PlrHealth, FLT_1
	
	mov ShilbrikMental, 0
	
	bpMEM32 FogDensity, MazeFog
	invoke alSourceStop, SndIntro
		
	.IF (MazeCheck)
		invoke alSourcePlay, SndMus[8]
		invoke IntToStr, StrLayerNumPtr, MazeLayer, TRUE
		invoke UI_ShowTextPopup, StrLayerNumber, UISubDur
		
		mov UIFadeVal, FLT_1
		mov UIFade, UI_FADE_IN
		mov UIFadeCallback, 0
		
		mov MazeState, MAZE_STATE_GAME
	.ELSE		
		invoke Maze_Generate, nRandSeed
	.ENDIF
	
	.IF (MazeLayer == 1)		
		mov PlrState, PLAYER_STATE_ENTER
		mov MazeState, MAZE_STATE_SAFE
		mov MazeStateTimer, 0
	.ELSE
		mov PlrState, PLAYER_STATE_GAME
		invoke bpAnimPlay, ADDR CamAnimPlr, ADDR AnimCamWalk
		.IF (MazeCheck)
			invoke Vector3Set, ADDR MazeCheckPos, 0, 0, 0
			invoke Vector3Set, ADDR MazeDoorPos, f(1), CamHeight, f(5)
			invoke Vector3Set, ADDR MazeCheckErasePos, f(1), f(1.5), f(0.5)
			invoke Vector3Copy, ADDR MazeCheckErasePosL, ADDR MazeCheckErasePos
			bpMEM32 CamPosL.Y, CamHeight
			invoke Plr_Teleport, f(1), f(4)
		.ELSE
			invoke Maze_GetRandomPos, ADDR CamPos, FALSE
			invoke Vector32DCopy, ADDR CamPosL, ADDR CamPos
		.ENDIF
	.ENDIF
	ret
GameStart ENDP

GameStartNew PROC EXPORT
	.IF !(NetSock)
		invoke alSourceStop, SndMus[20]
	.ENDIF
	call GameInit
	call Plr_Reset
	mov PlrState, PLAYER_STATE_INTRO_DARK
	mov MazeLayer, 1
	invoke Vector2Set, ADDR MazeSize, 5, 5
	mov MazeState, MAZE_STATE_SAFE
	mov MazeStateTimer, 0
	mov UIFade, UI_FADE_NONE
	mov UIFadeVal, 0
	mov GameState, GAME_STATE_GAME
	ret
GameStartNew ENDP

GPadInput PROC EXPORT InStruct:BPPtr, Input:BPPtr, ValPtr:BPPtr	
	mov pbx, InStruct
	invoke GPadParse, pbx
	
	.IF (BPEnum PTR [pbx] == BP_INPUT_JOY_AXIS)	; Fix parallel axes
		mov pcx, pax
		and pcx, not GAMEPAD_NEG
		mov pdx, Input
		and pdx, not GAMEPAD_NEG
		.IF (pcx == pdx)
			ASSUME pbx:PTR BPInJoyAxis
			.IF (pax != Input)
				mov pax, ValPtr
				mov REAL4 PTR [pax], 0
				ret
			.ENDIF
		.ENDIF
	.ENDIF
	.IF (Input == pax)
		mov pax, ValPtr
		.IF (BPEnum PTR [pbx] == BP_INPUT_JOY_AXIS)
			ASSUME pbx:PTR BPInJoyAxis
			mov ecx, [pbx].Position
			and ecx, not FLT_NEG
			mov REAL4 PTR [pax], ecx
		.ELSE
			ASSUME pbx:PTR BPInJoyButton
			.IF ([pbx].Pressed)
				mov DWORD PTR [pax], FLT_1
			.ELSE
				mov DWORD PTR [pax], 0
			.ENDIF
		.ENDIF
	.ENDIF
	ret
	.IF (Input >= GAMEPAD_LS_H) && (BPEnum PTR [pbx] == BP_INPUT_JOY_AXIS)
		ASSUME pbx:PTR BPInJoyAxis
		.IF (Input & GAMEPAD_NEG)
			fcmp [pbx].Position
			.IF (!Carry?) && (!Zero?)
				ret
			.ENDIF
		.ELSE
			fcmp [pbx].Position
			.IF (Carry?) && (!Zero?)
				ret
			.ENDIF
		.ENDIF
		mov eax, Input
		and eax, not GAMEPAD_NEG
		
		.IF (XInput)
			.IF (eax == GAMEPAD_RS_H)
				mov eax, BP_JOY_AXIS_U+64
			.ELSEIF (eax == GAMEPAD_TRIG_L)
				mov eax, BP_JOY_AXIS_Z+64
			.ENDIF
		.ENDIF
		sub eax, 64
		
		.IF ([pbx].Axis == eax)
			mov pax, ValPtr
			mov pcx, [pbx].Position
			and pcx, not FLT_NEG
			mov REAL4 PTR [pax], pcx
		.ENDIF
	.ELSE
		ASSUME pbx:PTR BPInJoyButton
		
		mov eax, Input
		.IF (!XInput)
			.IF (eax & GAMEPAD_TRIG_L)
				.IF (eax & GAMEPAD_NEG)
					mov [pbx].Button, 7
				.ELSE
					mov [pbx].Button, 8
				.ENDIF
			.ENDIF
		.ENDIF
		
		.IF ([pbx].Button == eax)
			print str$([pbx].Button), 13, 10
		.ENDIF
	.ENDIF
	ASSUME pbx:nothing
	ret
GPadInput ENDP

GPadParse PROC EXPORT InStruct:BPPtr
	mov pbx, InStruct
	.IF (BPEnum PTR [pbx] == BP_INPUT_JOY_AXIS)
		ASSUME pbx:PTR BPInJoyAxis
		
		mov eax, [pbx].Axis
		
		.IF (XInput)
			.IF ([pbx].Axis == BP_JOY_AXIS_Z)
				mov eax, GAMEPAD_TRIG_L-64
			.ELSEIF ([pbx].Axis == BP_JOY_AXIS_U)
				mov eax, GAMEPAD_RS_H-64
			.ENDIF
		.ELSE
			.IF ([pbx].Axis == BP_JOY_AXIS_V)
				mov eax, GAMEPAD_RS_V-64
			.ENDIF
		.ENDIF
		
		add eax, 64
		
		fcmp [pbx].Position
		.IF (Carry?)
			or eax, GAMEPAD_NEG
		.ENDIF
		
	.ELSE
		ASSUME pbx:PTR BPInJoyButton
		
		mov eax, [pbx].Button
		
		.IF (XInput)
			.IF (eax == 0)
				mov eax, 1
			.ELSEIF (eax == 1)
				mov eax, 2
			.ELSEIF (eax == 2)
				mov eax, 0
			.ELSEIF (eax >= 6) && (eax < BP_JOY_DPAD_UP)
				add eax, 2
			.ENDIF
		.ELSE
			.IF (eax == 6)
				mov eax, GAMEPAD_TRIG_L
			.ELSEIF (eax == 7)
				mov eax, GAMEPAD_TRIG_R
			.ENDIF
		.ENDIF
		
	.ENDIF
	ret
GPadParse ENDP

;   Manually initialize an ARB-compatible OpenGL context on FMain
InitARBContext PROC EXPORT
	LOCAL numFormats:UINT, pixelFormat:DWORD, pfd:PIXELFORMATDESCRIPTOR
	
	mov FMain.DeviceContext, rv(GetDC, FMain.Handle)

	vinvoke wglChoosePixelFormatARB, FMain.DeviceContext, \
	ADDR ARBPixelAttribsMSAA, 0, 1, ADDR pixelFormat, ADDR numFormats
	
	invoke DescribePixelFormat, FMain.DeviceContext, pixelFormat, \
	SIZEOF PIXELFORMATDESCRIPTOR, ADDR pfd
	.IF (!al)
		invoke bpError, s("Can't describe pixel format."), 0
		xor pax, pax
		ret
	.ENDIF
	
	invoke SetPixelFormat, FMain.DeviceContext, pixelFormat, ADDR pfd
	.IF (!al)
		invoke bpError, s("Can't set pixel format."), 0
		xor pax, pax
		ret
	.ENDIF
	invoke wglCreateContext, FMain.DeviceContext
	mov FMain.GraphicsContext, pax
	
	invoke wglMakeCurrent, FMain.DeviceContext, FMain.GraphicsContext
	
	invoke glEnable, GL_MULTISAMPLE
	
	invoke glEnable, GL_CULL_FACE
	invoke glShadeModel, GL_SMOOTH
	invoke glEnable, GL_DEPTH_TEST
	invoke glEnable, GL_TEXTURE_2D
	invoke glDepthFunc, GL_LEQUAL
	
	invoke glEnableClientState, GL_VERTEX_ARRAY
	invoke glEnableClientState, GL_TEXTURE_COORD_ARRAY
	invoke glEnableClientState, GL_NORMAL_ARRAY
	mov pax, TRUE
	ret
InitARBContext ENDP

InitAudio PROC EXPORT
	call InitAudioSystem
	print "Using OpenAL version "
	invoke alGetString, AL_VERSION
	print pax, 13, 10
	invoke alListenerf, AL_GAIN, SettingsAudioVolume
	ret
InitAudio ENDP

InitGraphics PROC EXPORT
	; Initialize the respective OpenGL context
	.IF (SettingsGraphicsMSAA) && (wglChoosePixelFormatARB)
		bpMEM32 ARBPixelAttribsMSAA[17*4], SettingsGraphicsMSAA
		.IF (!rv(InitARBContext))
			; MSAA failed, let's not crash
			mov SettingsGraphicsMSAA, 0
			invoke bpInitGLContext, OFFSET FMain
		.ENDIF
	.ELSE
		invoke bpInitGLContext, OFFSET FMain	; Initialize OpenGL context
	.ENDIF
	
	invoke wglGetProcAddress, s("wglSwapIntervalEXT")
	mov wglSwapIntervalEXT, pax
	.IF (wglSwapIntervalEXT)
		print "Got wglSwapIntervalEXT extension.", 13, 10
		invoke Settings_SetOption, OFFSET SettingsGraphicsVSync
	.ENDIF
	
	bpMEM32 bpAnimationFPS, f(24)
	bpMEM32 bpAnimInterpolateSpeed, f(1.5)
	
	invoke glHint, GL_FOG_HINT, GL_FASTEST
	invoke glHint, GL_PERSPECTIVE_CORRECTION_HINT, GL_FASTEST
	
	invoke glPixelStorei, GL_PACK_ALIGNMENT, 1
	invoke glPixelStorei, GL_UNPACK_ALIGNMENT, 1
	
	invoke glEnable, GL_LIGHTING
	invoke glEnable, GL_LIGHT0
	invoke glClearColor4fv, ADDR clBlack
	invoke glFogfv, GL_FOG_COLOR, ADDR clBlack
	invoke glLightModelfv, GL_LIGHT_MODEL_AMBIENT, ADDR clBlack
	invoke glLightfv, GL_LIGHT0, GL_SPECULAR, ADDR clWhite
	invoke glLightf, GL_LIGHT0, GL_CONSTANT_ATTENUATION, 0
	invoke glLightf, GL_LIGHT0, GL_LINEAR_ATTENUATION, f(0.5)
	
	invoke glEnable, GL_FOG
	
	invoke glColorMaterial, GL_FRONT, GL_DIFFUSE
	
	invoke glMaterialf, GL_FRONT, GL_SHININESS, f(64)
	invoke glMaterialfv, GL_FRONT, GL_SPECULAR, OFFSET clWhite
	ret
InitGraphics ENDP

InitNetwork PROC EXPORT
	LOCAL wsaData:WSADATA
	
	.IF (rv(WSAStartup, 202h, ADDR wsaData))
		print "WSAStartup failed.", 13, 10
		;call WSACleanup
	.ENDIF
	
	; Get random skin for player
	invoke nRand, 8	; Color
	mov NetPlayers[0].Skin, al
	invoke nRand, NET_PLAYER_FACES
	shl al, 4
	or NetPlayers[0].Skin, al
	ret
InitNetwork ENDP

LockMouse PROC EXPORT
	invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_LOCKED
	ret
LockMouse ENDP

MenuInit PROC EXPORT
	mov GameState, GAME_STATE_MENU
	mov LoadState, LOADING_TEXT
	call Settings_CheckSave
	mov HasSave, al
	mov PlrCanControl, FALSE
	call Plr_Reset
	invoke Vector3Copy, ADDR CamPos, ADDR Vector3Zero
	invoke Vector3Copy, ADDR CamPosL, ADDR Vector3Zero
	invoke Vector3Copy, ADDR CamPosA, ADDR Vector3Zero
	invoke Vector3Copy, ADDR CamRot, ADDR Vector3Zero
	invoke Vector3Copy, ADDR CamRotL, ADDR Vector3Zero
	invoke Vector3Copy, ADDR CamRotA, ADDR Vector3Zero
	
	invoke Vector3Copy, ADDR CamLightPos, ADDR MenuLight
	
	mov DrawWireframe, FALSE
	mov FreezeTime, FALSE
	mov Textureless, FALSE
	
	mov deltaScale, FLT_1
	
	mov PlrState, PLAYER_STATE_ETC
	mov CamAnimPlr.TrackPtr, 0
	mov UIState, UI_STATE_MENU_MAIN
	
	.IF (UIMenuSplash >= 2)
		.IF (rv(SndPlaying, SndMus[20]) != AL_PLAYING)
			invoke alSourcePlay, SndMus[20]
		.ENDIF
		mov UIMenuSplash, 2
	.ENDIF
	mov UIFade, UI_FADE_IN
	mov UIFadeCallback, 0
	mov UIFadeDisp, FLT_1
	mov UIFadeVal, FLT_1
	
	mov UIWhiteFadeVal, 0
	
	;invoke alSourcef, SndMus[20], AL_GAIN, f(1)
	invoke SndSetGain, ADDR SndMus[20], f(0.75)
	
	call Maze_Exit
	mov MazeStateCallback, 0
	mov NetUnformed, TRUE
	
	poll UnlockMouse
	ret
MenuInit ENDP

PauseGame PROC EXPORT Paused:BPBool
	.IF (Paused) && !(NetSock)
		mov deltaScale, 0
		invoke PauseSounds, TRUE
	.ELSE
		mov deltaScale, FLT_1
		.IF !(NetSock)
			invoke PauseSounds, FALSE
		.ENDIF
	.ENDIF
	ret
PauseGame ENDP

ProcessScene PROC EXPORT
	call Plr_Process
	call Maze_Process
	.IF !(FreezeTime)
		.IF (EBD)
			call EBD_Process
		.ENDIF
		.IF (HBD)
			call HBD_Process
		.ENDIF
		.IF (HDL)
			call HDL_Process
		.ENDIF
		.IF (Kubale)
			call Kubale_Process
		.ENDIF
		.IF (Shilbrik)
			call Shilbrik_Process
		.ENDIF
		.IF (Vebra)
			call Vebra_Process
		.ENDIF
		.IF (Virdya)
			call Virdya_Process
		.ENDIF
		.IF (Wmblyk)
			call Wmblyk_Process
		.ENDIF
	.ENDIF
	.IF (WBBK)
		call WBBK_Process
	.ENDIF
	.IF (NetSock)
		call Net_Process
	.ENDIF
	.IF (GameState == GAME_STATE_MENU) && (GameComplete & GAME_COMPLETE_CROA)
		mov CamLightPos.Y, rv(flLerp, CamLightPos.Y, 0, deltaTime)
	.ENDIF
	
	call Maze_LateProcess
	call Plr_LateProcess
	ret
ProcessScene ENDP

UnlockMouse PROC EXPORT
	invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_VISIBLE
	ret
UnlockMouse ENDP

;   FMain bindings
OnCreate PROC EXPORT
	
	call InitAudio
	call InitGraphics
	call InitNetwork
	print "Finished base initialization.", 13, 10
	
	call FX_Create
	call UI_Create
	print "Finished scripts initialization.", 13, 10
	
	; Game loads assets in OnRender and then executes GameInit
	ret
OnCreate ENDP

OnFixed PROC EXPORT
	.IF (deltaScale) || ((MazeMotryaSeen) && (MazeMotrya))
		call FixedScene
	.ENDIF
	ret
OnFixed ENDP

OnInput PROC EXPORT BPInStruct:BPPtr
	LOCAL axisVal:REAL4;, joyInfo:JOYINFOEX
	ASSUME pbx:PTR BPInput
	mov pbx, BPInStruct
	
	; Set current input method
	.IF ([pbx].InType == BP_INPUT_MOUSE_BUTTON || [pbx].InType == BP_INPUT_KEY)
		mov InputMethod, INPUT_KEYBOARD_MOUSE
	.ELSEIF ([pbx].InType == BP_INPUT_JOY_AXIS \
	|| [pbx].InType == BP_INPUT_JOY_BUTTON)
		mov InputMethod, INPUT_JOYSTICK
	.ENDIF
	
	.IF ([pbx].InType == BP_INPUT_MOUSE_MOVE)
		ASSUME pbx:PTR BPInMouseMove
		.IF ([pbx].Relative.x)
			fild [pbx].Relative.x
			fmul f(0.01)
			fmul SettingsControlsMouseSensitivity
			fadd InputLook.X
			fstp InputLook.X
		.ENDIF
		.IF ([pbx].Relative.y)
			fild [pbx].Relative.y
			fmul f(0.01)
			fmul SettingsControlsMouseSensitivity
			fadd InputLook.Y
			fstp InputLook.Y
		.ENDIF
	.ELSEIF ([pbx].InType == BP_INPUT_KEY) \
	|| ([pbx].InType == BP_INPUT_MOUSE_BUTTON)
		ASSUME pbx:PTR BPInKey
		mov al, [pbx].Pressed
		mov pcx, [pbx].Keycode
		
		.IF (pcx < 256) && ([pbx].Keycode != VK_MWHEEL_DOWN) && \
		([pbx].Keycode != VK_MWHEEL_UP)
			.IF (Keys[pcx] == al)
				ret
			.ENDIF
			mov Keys[pcx], al
		.ENDIF
			
		mov LastInput, 0
		bpMEM32 LastInputTimer, LastInputTimes[0]
		
		.IF ([pbx].Pressed)
			.IF (UIBinding == BIND_KEY_MOUSE) && ([pbx].Keycode != VK_ESCAPE)
				mov pax, UIBindAction
				bpMPM BPPtr PTR [pax], [pbx].Keycode
				call UI_HandleMenuEscape
				mov SettingsChanged, TRUE
			.ENDIF
			
			; OnEdit
			.IF (UIFocusType == UI_EDIT)
				invoke UI_EditInput, [pbx].Keycode
			.ENDIF
			
			SWITCH [pbx].Keycode
				CASE IBMenu, VK_ESCAPE
					call UI_HandleMenuEscape
				CASE IBUIUp
					mov InputUIUp, TRUE
					mov LastInput, OFFSET InputUIUp
				CASE IBUIDown
					mov InputUIDown, TRUE
					mov LastInput, OFFSET InputUIDown
				CASE IBUILeft
					mov InputUILeft, TRUE
					mov LastInput, OFFSET InputUILeft
				CASE IBUIRight
					mov InputUIRight, TRUE
					mov LastInput, OFFSET InputUIRight
				
				CASE IBUIConfirm
					mov InputUIConfirm, TRUE
					mov InputUIConfirmT, TRUE
					
				CASE VK_CAPITAL
					neg CapsLock
				
				CASE VK_F4, VK_F11
					;.IF (Keys[VK_MENU])	; no need to hardcode this?
						;invoke bpDestroyForm, ADDR FMain
						;ret
					;.ENDIF
					.IF !(Keys[VK_MENU])
						.IF (FMain.WindowMode == BP_WINDOW_MODE_FULLSCREEN) || \
						(FMain.WindowMode == BP_WINDOW_MODE_FULLSCREEN_EX)
							mbm SettingsGraphicsWindowMode, ScreenMode
						.ELSE
							mbm ScreenMode, SettingsGraphicsWindowMode
							mov SettingsGraphicsWindowMode,BP_WINDOW_MODE_FULLSCREEN
						.ENDIF
						invoke Settings_SetOption, \
						OFFSET SettingsGraphicsWindowMode
					.ENDIF
					
				; Mouse
				CASE VK_LBUTTON
					.IF (UIState == UI_STATE_GAME)
						invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_LOCKED
					.ENDIF
					mov InputUIConfirm, TRUE
					mov InputUIConfirmT, TRUE
				CASE VK_MWHEEL_DOWN
					add UIScroll, UI_BTN_H + UI_BTN_M
				CASE VK_MWHEEL_UP
					sub UIScroll, UI_BTN_H + UI_BTN_M
					
				IFDEF MODE_DEBUG
				CASE 'C'
					.IF (Keys[VK_SHIFT])
						xor PlrItems, MAZE_ITEM_COMPASS
					.ELSEIF (Keys[VK_CONTROL])
						invoke Maze_CollectItem, MAZE_ITEM_KEY, NetSock
					.ENDIF
				CASE 'E'
					.IF (Keys[VK_SHIFT])
						invoke EBD_Spawn, EBD_ACTIVE
					.ENDIF
				
				CASE 'F'
					bpMEM32 deltaScale, f(4)
					invoke MulSoundPitch, f(4)
				CASE 'H'
					.IF (Keys[VK_SHIFT])
						invoke Shilbrik_Spawn, SHILBRIK_PASSIVE
					.ELSE
						invoke HDL_Spawn, HDL_WANDER
						invoke Vector32DSet, ADDR HDLPos, f(1), f(1)
					.ENDIF
				CASE 'I'
					mov MazeState, MAZE_STATE_WAIT_IMPACT
					mov MazeStateTimer, 0
					invoke alSourceStop, SndSiren
				CASE 'L'
					mov UIMenuSplash, 0
					mov UIMenuSplashTimer, 0
				CASE 'R'
					print str$(rv(nRand, 2)), 13, 10
					.IF (Maze)
						call Maze_Free
						.IF (Keys[VK_SHIFT])
							mov eax, 123456789
						.ELSEIF (Keys[VK_CONTROL])
							mov eax, MazeStartSeed
						.ELSE
							mov eax, nRandSeed
						.ENDIF
						invoke Maze_Generate, eax
					.ENDIF
				CASE 'T'
					invoke Plr_Teleport, MazeDoorPos.X, MazeDoorPos.Z
					mov PlrState, PLAYER_STATE_EXIT
				CASE 'K'
					.IF (Keys[VK_SHIFT])
						invoke Kubale_Spawn, KUBALE_EVENT
					.ELSEIF (Keys[VK_CONTROL])
						call Maze_ResetEntities
					.ELSE
						invoke Kubale_Spawn, KUBALE_ACTIVE
					.ENDIF
				CASE 'M'
					call Maze_GenerateLayoutTex
					xor PlrItems, MAZE_ITEM_MAP
				CASE 'P'
					.IF (Keys[VK_SHIFT])
						mov UIPlush, 3
						vinvoke Vector2Set, OFFSET UIPlushSqueak, 0, 0
						mov UIPlushSqueaked, FALSE
						vinvoke Vector3Set, OFFSET UIPlushPos, 0, f(-0.25), f(-5)
						bpMEM32 UIPlushRot.Y, f(-540)
						mov UIPlushColor.W, FLT_1
					.ELSE
						mov PlrPowerupDur, FLT_1
						mov PlrPowerupVal, 0
						inc PlrPowerup
						.IF (PlrPowerup > 4)
							mov PlrPowerup, MAZE_POWERUP_NONE
						.ENDIF
					.ENDIF
				CASE 'B'
					.IF (Keys[VK_SHIFT])
						invoke Wmblyk_Spawn, WMBLYK_STEALTH_WAIT
					.ELSEIF (Keys[VK_CONTROL])
						invoke Wmblyk_Spawn, WMBLYK_WALK
					.ELSE
						invoke Wmblyk_Spawn, WMBLYK_STILL
					.ENDIF
				CASE 'V'
					invoke Virdya_Spawn, VIRDYA_CHILL
				CASE 'X'
					mov PlrState, PLAYER_STATE_ENTER
				CASE 'Z'
					.IF (Keys[VK_SHIFT])
						mov MazeShn, MAZE_SHN_INEVITABLE
						mov MazeShnTimer, 0
					.ELSE
						mov MazeMotrya, 0
						mov MazeMotryaTimer, 0
					.ENDIF
				CASE VK_OEM_PLUS
					.IF (Keys[VK_SHIFT])
						add MazeLayer, 5
					.ELSEIF (Keys[VK_CONTROL])
						.IF (Maze)
							inc MazeSize[0]
							inc MazeSize[4]
							call Maze_Free
							invoke Maze_Generate, nRandSeed
						.ENDIF
					.ELSE
						inc MazeLayer
					.ENDIF
					invoke IntToStr, StrLayerNumPtr, MazeLayer, TRUE
					invoke UI_ShowTextPopup, StrLayerNumber, UISubDur
					
				CASE VK_OEM_MINUS
					.IF (Keys[VK_SHIFT])
						sub MazeLayer, 5
					.ELSEIF (Keys[VK_CONTROL])
						.IF (Maze)
							dec MazeSize[0]
							dec MazeSize[4]
							call Maze_Free
							invoke Maze_Generate, nRandSeed
						.ENDIF
					.ELSE
						dec MazeLayer
					.ENDIF
					invoke IntToStr, StrLayerNumPtr, MazeLayer, TRUE
					invoke UI_ShowTextPopup, StrLayerNumber, UISubDur

				CASE VK_F3
					not UIDebug
				CASE VK_MBUTTON
					not DrawWireframe
				CASE '0'
					mov MazeNote, 9 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWall
				CASE '1'
					mov MazeNote, 10 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallClerestory
				CASE '2'
					mov MazeNote, 11 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallWainscot
				CASE '3'
					mov MazeNote, 4 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallColumn
				CASE '4'
					mov MazeNote, 5 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallArch
				CASE '5'
					mov MazeNote, 6 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallTunnel
				CASE '6'
					mov MazeNote, 7 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallSlit
				CASE '7'
					mov MazeNote, 8 or 32
					invoke Vector32DCopy, ADDR MazeNotePos, ADDR Vector3One
					bpMEM32 MazeCurWallMDL, MdlWallSlant
				ENDIF
			ENDSW
			
			; REBINDABLE
			SWITCH [pbx].Keycode
				CASE IBUp
					mov InputAxes[0], FLT_1
				CASE IBDown
					mov InputAxes[4], FLT_1
				CASE IBLeft
					mov InputAxes[8], FLT_1
				CASE IBRight
					mov InputAxes[12], FLT_1
				CASE IBLookUp
					mov InputAxes[16], FLT_1
				CASE IBLookDown
					mov InputAxes[20], FLT_1
				CASE IBLookLeft
					mov InputAxes[24], FLT_1
				CASE IBLookRight
					mov InputAxes[28], FLT_1
				CASE IBCrouch
					mov InputCrouch, 1
				CASE IBGlyph
					mov InputGlyph, 1
				CASE IBAction
					mov InputAction, 1
				CASE IBConfirm
					mov InputConfirm, 1
				CASE IBPlayers
					mov InputPlayers, 1
				CASE IBPowerup
					mov InputPowerup, 1
			ENDSW
		.ELSE
			SWITCH [pbx].Keycode
				CASE IBUIUp
					mov InputUIUp, FALSE
				CASE IBUIDown
					mov InputUIDown, FALSE
				CASE IBUILeft
					mov InputUILeft, FALSE
				CASE IBUIRight
					mov InputUIRight, FALSE
				
				CASE IBUIConfirm
					mov InputUIConfirm, FALSE
					
				; Mouse
				CASE VK_LBUTTON
					mov InputUIConfirm, FALSE
					
				IFDEF MODE_DEBUG
				CASE 'F'
					bpMEM32 deltaScale, f(1)
					invoke MulSoundPitch, f(0.25)
				ENDIF
			ENDSW
			
			; REBINDABLE
			SWITCH [pbx].Keycode
				CASE IBUp
					mov InputAxes[0], 0
				CASE IBDown
					mov InputAxes[4], 0
				CASE IBLeft
					mov InputAxes[8], 0
				CASE IBRight
					mov InputAxes[12], 0
				CASE IBLookUp
					mov InputAxes[16], 0
				CASE IBLookDown
					mov InputAxes[20], 0
				CASE IBLookLeft
					mov InputAxes[24], 0
				CASE IBLookRight
					mov InputAxes[28], 0
				CASE IBCrouch
					mov InputCrouch, 0
				CASE IBGlyph
					mov InputGlyph, 0
				CASE IBAction
					mov InputAction, 0
				CASE IBConfirm
					mov InputConfirm, 0
				CASE IBPlayers
					mov InputPlayers, 0
				CASE IBPowerup
					mov InputPowerup, 0
			ENDSW
		.ENDIF
	.ELSEIF ([pbx].InType == BP_INPUT_JOY_AXIS) \
	|| ([pbx].InType == BP_INPUT_JOY_BUTTON)		
		mov eax, DWORD PTR [pbx]
		mov ecx, SIZEOF BPJoystick
		mul ecx
		.IF (bpJoysticks[eax].NumAxes == 4)
			mov XInput, FALSE
		.ELSE
			mov XInput, TRUE
		.ENDIF
		
		mov LastInput, 0
		bpMEM32 LastInputTimer, LastInputTimes[0]
		
		.IF (UIBinding == BIND_JOYSTICK)
			.IF (BPEnum PTR [pbx] == BP_INPUT_JOY_AXIS)
				ASSUME pbx:PTR BPInJoyAxis
				bpMEM32 axisVal, [pbx].Position
				and axisVal, not FLT_NEG
				fcmp axisVal, f(0.3)
				jc skipBind	; axisVal < 0.3
			.ENDIF
			mov pcx, UIBindAction
			mov BPPtr PTR [pcx], rv(GPadParse, pbx)
			print str$(BPPtr PTR [pcx]), 13, 10
			call UI_HandleMenuEscape
			mov SettingsChanged, TRUE
			skipBind:
		.ELSE
			invoke GPadInput, pbx, JBUIUp, ADDR InputUIUp
			.IF (InputUIUp)
				mov LastInput, OFFSET InputUIUp
			.ENDIF
			invoke GPadInput, pbx, JBUIDown, ADDR InputUIDown
			.IF (InputUIDown)
				mov LastInput, OFFSET InputUIDown
			.ENDIF
			invoke GPadInput, pbx, JBUILeft, ADDR InputUILeft
			.IF (InputUILeft)
				mov LastInput, OFFSET InputUILeft
			.ENDIF
			invoke GPadInput, pbx, JBUIRight, ADDR InputUIRight
			.IF (InputUIRight)
				mov LastInput, OFFSET InputUIRight
			.ENDIF
			invoke GPadInput, pbx, JBUIConfirm, ADDR InputUIConfirm
			bpMEM32 InputUIConfirmT, InputUIConfirm
			
			invoke GPadInput, pbx, JBMenu, ADDR InputMenu
			.IF (InputMenu)
				call UI_HandleMenuEscape
				mov InputMenu, FALSE
			.ENDIF
			invoke GPadInput, pbx, JBCancel, ADDR InputMenu
			.IF (InputMenu)
				.IF (UIState >= UI_STATE_MENU_PAUSE)
					call UI_HandleMenuEscape
				.ENDIF
				mov InputMenu, FALSE
			.ENDIF
		
			; REBINDABLE
			invoke GPadInput, pbx, JBUp, ADDR InputAxes[0]
			invoke GPadInput, pbx, JBDown, ADDR InputAxes[4]
			invoke GPadInput, pbx, JBLeft, ADDR InputAxes[8]
			invoke GPadInput, pbx, JBRight, ADDR InputAxes[12]
			
			invoke GPadInput, pbx, JBLookUp, ADDR InputAxes[16]
			invoke GPadInput, pbx, JBLookDown, ADDR InputAxes[20]
			invoke GPadInput, pbx, JBLookLeft, ADDR InputAxes[24]
			invoke GPadInput, pbx, JBLookRight, ADDR InputAxes[28]
			
			invoke GPadInput, pbx, JBCrouch, ADDR InputCrouch
			invoke GPadInput, pbx, JBGlyph, ADDR InputGlyph
			invoke GPadInput, pbx, JBAction, ADDR InputAction
			invoke GPadInput, pbx, JBConfirm, ADDR InputConfirm
			
			invoke GPadInput, pbx, JBPlayers, ADDR InputPlayers
			invoke GPadInput, pbx, JBPowerup, ADDR InputPowerup
		.ENDIF
	.ENDIF
	
	ret
OnInput ENDP

OnRender PROC EXPORT
	LOCAL v3Val:Vector3
	
	.IF (PollProcPtr != -1)
		mov pax, PollProcPtr
		dec PollProcPtr
		call PollProcStack[pax*SIZEOF BPPtr]
	.ENDIF
	
	fld deltaTime
	fmul f(2)
	fst delta2
	fmul f(5)
	fst delta10
	fmul f(2)
	fstp delta20
	
	fld1
	fdiv deltaUnscaled
	fistp FPS		; FPS
	
	.IF (FMain.MouseMode == BP_MOUSE_MODE_LOCKED)
		.IF (!FMain.Focused)
			invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_VISIBLE
		.ENDIF
	.ENDIF
	
	; Repeat last input
	.IF (LastInput)
		fld LastInputTimer[0]
		fsub deltaUnscaled
		fstp LastInputTimer[0]
		
		.IF (LastInputTimer[0] & FLT_NEG)
			fld LastInputTimer[4]
			fsub deltaUnscaled
			fstp LastInputTimer[4]
			
			.IF (LastInputTimer[4] & FLT_NEG)
				mov pax, LastInput
				mov BYTE PTR [pax], TRUE
				
				fld LastInputTimer[4]
				fadd LastInputTimes[4]
				fstp LastInputTimer[4]
			.ENDIF
		.ENDIF
	.ENDIF
				
	invoke glViewport, 0, 0, FXRenderSize.X, FXRenderSize.Y
	.IF (ClearBuffers)
		invoke glClear, GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT
	.ENDIF
	invoke glStencilOp, GL_KEEP, GL_KEEP, GL_REPLACE
	invoke glColor4fv, OFFSET clWhite
	invoke glAlphaFunc, GL_GREATER, f(0.5)
	
	invoke glMatrixMode, GL_PROJECTION
	call glLoadIdentity
	
	invoke gluPerspectivef, CamFOV, FMain.Aspect, f(0.01), f(1000)
	
	invoke glMatrixMode, GL_MODELVIEW
	call glLoadIdentity
	
	.IF (Loading)
		call LoadResources
		call UI_Draw
		
		call glFlush
		ret
	.ELSEIF (LoadState == LOADING_FINISHED)
		call MenuInit
		;call GameInit
	.ENDIF
	
	; Processing
	call UI_Process
	.IF (deltaTime)
		call ProcessScene
	.ENDIF
	
	invoke glLightfv, GL_LIGHT0, GL_POSITION, ADDR CamLightPos	; Draw light
	
	Vector3Push CamRotL
	;invoke Vector3Negate, ADDR CamRotL
	fld CamRotL.Y
	fadd PI
	fchs
	fstp CamRotL.Y
	invoke glRotate3fvr, ADDR CamRotL	; Cam matrix
	Vector3Pop CamRotL
	Vector3Push CamPosL
	invoke Vector3Negate, ADDR CamPosL
	invoke glTranslate3fv, ADDR CamPosL
	Vector3Pop CamPosL
	
	mov eax, FogDensity
	.IF (FogDensity[4] != eax)
		mov FogDensity[4], eax
		fld FogMinLn
		fdiv FogDensity
		fst FogEndDist
		fmul st, st
		fstp FogEndDistSqr
	.ENDIF
	
	; Drawing
	invoke glColor4fv, ADDR clWhite
	invoke glFogf, GL_FOG_DENSITY, FogDensity
	invoke glMaterialfv, GL_FRONT, GL_DIFFUSE, ADDR clWhite
	
	IFDEF MODE_DEBUG
	.IF (UIDebug)
		invoke glBindTexture, GL_TEXTURE_2D, 0
		invoke glDisable, GL_LIGHTING
		invoke glDisable, GL_FOG
		invoke glColor4fv, ADDR clRed
		invoke glBegin, GL_LINES
		Vector3Push CamPosL
		bpMEM32 CamPosL.Y, f(0.5)
		invoke glVertex3fv, ADDR CamPosL
		invoke Vector3Add, ADDR CamPosL, ADDR PlrForward
		invoke glVertex3fv, ADDR CamPosL
		Vector3Pop CamPosL
		invoke glEnd
		invoke glEnable, GL_LIGHTING
		invoke glEnable, GL_FOG
		invoke glColor4fv, ADDR clWhite
	.ENDIF
	ENDIF
	
	call DrawScene
	call UI_Draw
	
	mov InputUIUp, FALSE
	mov InputUIDown, FALSE
	mov InputUIConfirmT, FALSE
	
	invoke Vector2Set, ADDR InputLook, 0, 0
	mov PlrHeightOffset, 0
	
	call glFlush
	ret
OnRender ENDP

OnResize PROC EXPORT
	fild FMain.ScreenSize.x
	fstp ScreenSizeF.X
	fild FMain.ScreenSize.y
	fstp ScreenSizeF.Y
	
	mov eax, FMain.ScreenSize.x
	shr eax, 1
	mov ScreenHalf.X, eax
	mov eax, FMain.ScreenSize.y
	shr eax, 1
	mov ScreenHalf.Y, eax
	
	call FX_Resize
	call UI_Resize

	mov FMain.DefaultFlag, FALSE			; We handle resizing ourselves (FX)
	invoke bpSetScreenCenter, ADDR FMain	; This is default behavior
	ret
OnResize ENDP

OnStart PROC EXPORT
	; Will start loading resources
	call LoadResources
	; Wait for frame to establish, then continue loading
	mov LoadState, LOADING_WAIT
	
	;bpMEM32 bpFixedInterval, f(0.04166666667)
	
	; Apply window settings, this will call OnRender
	invoke bpSetDisplayDevice, ADDR FMain, SettingsGraphicsDisplay
	invoke bpSetScreenSize, ADDR FMain, SettingsGraphicsResolution[0], \
	SettingsGraphicsResolution[4]
	invoke Settings_SetOption, OFFSET SettingsGraphicsWindowMode
	
	; Continue loading after OnRender calls ended
	mov LoadState, LOADING_TEXT+1
	
	invoke StrShift, ADDR StrDeadL, -14
	invoke StrShift, ADDR StrTipL, -14
	ret
OnStart ENDP

;   FARB bindings
FARBOnCreate PROC EXPORT
	invoke bpInitGLContext, OFFSET FARB
	
	invoke wglGetProcAddress, s("wglChoosePixelFormatARB")
	mov wglChoosePixelFormatARB, pax
	.IF (wglChoosePixelFormatARB)
		print "Got wglChoosePixelFormatARB extension.", 13, 10
	.ELSE
		print "wglChoosePixelFormatARB not retrieved.", 13, 10
	.ENDIF
	
	invoke wglGetProcAddress, s("wglGetPixelFormatAttribivARB")
	mov wglGetPixelFormatAttribivARB, pax
	.IF (wglGetPixelFormatAttribivARB)
		print "Got wglGetPixelFormatAttribivARB extension.", 13, 10
	.ELSE
		print "wglGetPixelFormatAttribivARB not retrieved.", 13, 10
	.ENDIF
	
	invoke bpDestroyForm, OFFSET FARB
	ret
FARBOnCreate ENDP

start:
	print OFFSET AsmTime, 13, 10
	
	finit
	
	; Set FPU precision mode to single precision
	invoke fpuSetPrecision, FPU_PRECISION_REAL4
	; Helps detect cases with 1.#INF00 and such (doesn't help tracing them tho)
	IFDEF MODE_DEBUG
	invoke fpuSetInterrupt, FPU_EXCEPTION_INVALID
	ENDIF
	
	; Randomize nRand random generation
	call nRandomize
	
	; Load settings from .\settings.ini
	invoke Settings_Load, OFFSET SettingsIniAudio
	invoke Settings_Load, OFFSET SettingsIniControls
	invoke Settings_Load, OFFSET SettingsIniGraphics
	invoke Settings_Load, OFFSET SettingsIniMisc
	
	; Create dummy form to load wgl functions required for MSAA
	mov FARB.OnCreate, OFFSET FARBOnCreate
	invoke bpCreateForm, OFFSET FARB
	
	; Create main form
	; Assign callback functions
	mov FMain.OnCreate,	OFFSET OnCreate
	mov FMain.OnFixed,	OFFSET OnFixed
	mov FMain.OnInput,	OFFSET OnInput
	mov FMain.OnRender,	OFFSET OnRender
	mov FMain.OnResize,	OFFSET OnResize
	mov FMain.OnStart,	OFFSET OnStart
	
	; Set FMain parameters according to loaded settings
	mov FMain.Caption, OFFSET AppName
	.IF (SettingsControlsRawMouse)
		or FMain.InputFlags, MOUSE_RAW
	.ENDIF
	.IF (SettingsControlsJoystick)
		or FMain.InputFlags, JOYSTICK_RAW
	.ENDIF
	mov FMain.WindowStyle, WS_OVERLAPPED or WS_CAPTION or WS_SYSMENU or \
	WS_MINIMIZEBOX
	
	invoke bpCreateForm, OFFSET FMain
	
	print "Exiting...", 13, 10
	
	call Net_Close
	call WSACleanup
	; Form processing exited, we can safely terminate process
	invoke TerminateProcess, rv(GetCurrentProcess), 0
end start