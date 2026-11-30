ENUM	UI_FADE_NONE, \
		UI_FADE_IN,	\
		UI_FADE_OUT
		
ENUML	
		E UI_STATE_GAME
		E UI_STATE_FADING
		E UI_STATE_MENU_PAUSE
		E UI_STATE_MENU_MAIN
		E UI_STATE_MENU_REALLY_EXIT
		
		E UI_STATE_MENU_MULTIPLAYER
		
		E UI_STATE_MENU_EXTRAS
		E 	UI_STATE_MENU_EXTRA_INSPECT
		
		E UI_STATE_MENU_SETTINGS
		E 	UI_STATE_MENU_SETTINGS_GRAPHICS
		E 	UI_STATE_MENU_SETTINGS_CONTROLS
		
		; UI_STATE_MENU_SETTINGS_GRAPHICS tree
		E 	UI_STATE_MENU_SETTINGS_GRAPHICS_EFFECTS
		E 	UI_STATE_MENU_SETTINGS_GRAPHICS_GAMMA
		
		; UI_STATE_MENU_SETTINGS_CONTROLS tree
		E	UI_STATE_MENU_SETTINGS_CONTROLS_BINDINGS
		
; UI parameters and values
UI_SCALE	EQU 4
UI_BRD_M	EQU 4*UI_SCALE				; Border margin
UI_BTN_H	EQU 12*UI_SCALE				; Button height; height of text
UI_BTN_M	EQU 2*UI_SCALE				; Button margin (only between two 
										; buttons, not around)
UI_BTN_W	EQU 80*UI_SCALE				; Button width
UI_BTN_WS	EQU UI_BTN_W/2 - UI_BTN_M	; Small button width
UI_CB_MAX	EQU 7						; Max amount of cb items before scroll
UI_EDIT_H	EQU 20*UI_SCALE
UI_EDIT_CH	EQU UI_BTN_H - 2*UI_SCALE
UI_HR_H		EQU UI_HR_T + UI_BTN_M*2	; UI horizontal line height
UI_HR_T		EQU 1*UI_SCALE				; UI horizontal line thickness
UI_NOTE		EQU 160*UI_SCALE
UI_SLD_H	EQU 2*UI_SCALE				; Slider line height
UI_SLD_T	EQU 5*UI_SCALE				; Slider tack size
UI_TXT_H	EQU 8*UI_SCALE				; Text height
UI_TXT_M	EQU 4*UI_SCALE				; Text margin

UI_ICON_W	EQU 16*UI_SCALE
UI_LOAD_S	EQU 48*UI_SCALE
UI_POWERUP	EQU 48*UI_SCALE

ENUM	UI_NONE, \
		UI_BUTTON, \
		UI_BUTTON_SMALL, \
		UI_CLICKER, \
		UI_SLIDER, \
		UI_COMBOBOX, \
		UI_CHECKBOX, \
		UI_MAPPER, \
		UI_EDIT, \
		UI_ICON
		
ENUM	UICB_NONE, \
		UICB_LANGUAGE, \
		UICB_RESOLUTION, \
		UICB_DISPLAYMODE, \
		UICB_DISPLAYDEV, \
		UICB_MSAA, \
		UICB_PIXELIZATION, \
		UICB_POSTERIZATION
		
ENUM	UIPP_NONE, \
		UIPP_EXIT, \
		UIPP_DISCARD, \
		UIPP_RESTART, \
		UIPP_BIND, \
		UIPP_OVERWRITE, \
		UIPP_CONNFAIL, \
		UIPP_SERVDISC, \
		UIPP_MULTIPLAYER
.CONST
UISubDur		REAL4 4.0


.DATA
IFDEF MODE_DEBUG
UIDebug			BPBool FALSE
ENDIF

UIState			DWORD UI_STATE_MENU_MAIN

UIBinding		BPEnum BIND_NONE
UIBindAction	BPPtr 0
UIBindStr		BPPtr 0

UIButtonType	BPEnum UI_BUTTON
UIButtonJump	BPBool FALSE	; Jump to button that's in focus

UIComboboxCount		DWORD 0
UIComboboxHeight	DWORD 0
UIComboboxMenu		SDWORD 0
UIComboboxNames		BPPtr 0		; Array of 32-length strings
UIComboboxSelected	BYTE 0	; Currently selected item to display check
UIComboboxXLerp		REAL4 0.0

UIDisabled			BPBool FALSE

UIEditCurPos		SDWORD 256
UIEditStrPtr		BPPtr 0
UIEditStrLen		DWORD 0
UIEditStrMaxLen		DWORD 0
UIEditNumeric		BPBool FALSE

UIID				BYTE 0

UIFade				BPEnum UI_FADE_NONE
UIFadeCallback		BPPtr 0
UIFadeVal			REAL4 0.0	; Raw fade value (0.0 - 1.0)
UIFadeBase			REAL4 1.0	; Base fade val
UIFadeDisp			REAL4 0.0	; Fade displayed alpha (UIFadeVal and PlrHealth)

UIFocus				BYTE 0
UIFocusBeforePopup	BYTE 0
UIFocusType			BPEnum UI_NONE
UIPressed			BYTE 0
UIPressedPrev		BYTE 0, 0

UILoadTimer			REAL4 0.0
UILoadTex			DWORD 0

UIMenuSplash		BPEnum 0
UIMenuSplashTimer	REAL4 0.0

UIMove				SDWORD 0
UIPopupMenu			DWORD 0
UIScroll			SDWORD 0
UIScrollLimit		DWORD 0
UIScrollPressed		BPBool FALSE
UIScrollable		BPBool FALSE
UIShadow			BPBool FALSE
UISliderDispVal		BPPtr 0
UISliderRange		REAL4 0.0, 1.0
UISliderStep		REAL4 0.0
UISliderZeros		BPBool TRUE
UISmallButtons		BPBool FALSE
UIXFrom				SDWORD 0

UIDeadTipStr		BPPtr 0

UIPlush				BPEnum 0
UIPlushPos			Vector3 <>
UIPlushVel			Vector2 <>
UIPlushRot			Vector2 <>
UIPlushSqueak		REAL4 0.0, 0.0	; Val, velocity
UIPlushSqueaked		BPBool FALSE
UIPlushColor		Vector4 <1.0, 1.0, 1.0, 1.0>

UITextPopup			BPEnum UI_FADE_NONE
UITextPopupTimer	REAL4 0.0
UITextPopupY		REAL4 0.0
UITextPopupSmall	BPBool FALSE
UITextPopupStr		BPPtr 0

ENUM \
	UI_CC_START_DURATION, \
	UI_CC_START_END

UISubtitlesStr		BPPtr 0
UISubtitlesTimer	REAL4 0.0
UISubLastRandom		BPPtr 0
UISubPlayCount		DWORD 0
UISubPlayMode		BPEnum UI_CC_START_DURATION
UISubPlayPtr		BPPtr 0		; Expects a pointer to an array of [start - end]
UISubPlaySnd		DWORD 0
UISubPlayStrPtr		BPPtr 0
UISubPlayTimer		REAL4 0.0
UISubType			BPBool FALSE
UISubTypeDur		REAL4 0.05
UISubTypeLen		DWORD 0
UISubTypeTimer		REAL4 0.0


UISTTPos			SDWORD 0
UISTTDir 			BPBool FALSE

UIWhiteFade			BPEnum UI_FADE_NONE
UIWhiteFadeVal		REAL4 0.0

UIInteractPrompt	BPPtr 0

UIDisplays			BPPtr 0	; Array of DWORD
UILangs				BPPtr 0	; Array of BYTE[32]
UIPresets			BPPtr 0	; Array of BYTE[32]
UIMSAA				BPPtr 0	; Array of DWORD
UIResolutions		BPPtr 0 ; Array of Vector2
UIScaleSnap			REAL4 0.5, 0.75, 1.0, 1.5, 2.0, 2.5, 3.0, 4.0

.DATA?
UIResSize			BPPtr ?
UIMouseScaled		Vector2 <?, ?>
UIScreenCntAcc		Vector2 <?, ?>
UIScreenScaled		Vector4 <?, ?, ?, ?>
UIScaleForMouse		REAL4 ?
UIScaleReal			REAL4 ?

.CODE
UI_DrawRectangle PROTO :DWORD, :DWORD
UI_MouseFocus PROTO :SDWORD, :SDWORD, :DWORD, :DWORD, :BYTE
UI_ShowTextPopupHint PROTO :BPPtr, :BPBool
UI_Text PROTO :BPPtr, :SDWORD, :SDWORD, :BPEnum, :BPEnum

FontSize MACRO FontWidth:REQ, FontHeight:REQ
	invoke Vector2Set, ADDR bpFontWidth, f(%(FontWidth*UI_SCALE)), \
	f(%(FontHeight*UI_SCALE))
ENDM

IFDEF MODE_DEBUG
UI_DrawDebug PROC EXPORT
	invoke glEnable, GL_ALPHA_TEST
	push bpFontWidth
	push bpFontHeight
	
	FontSize 2, 4
	
	call glLoadIdentity
	RenderText "FPS: ", 16, 8
	RenderText str$(FPS), 72, 8
	.IF (Keys[VK_SHIFT])
		RenderText real4$(CamPosL.X), 16, 32
		RenderText real4$(CamPosL.Y), 112, 32
		RenderText real4$(CamPosL.Z), 208, 32
		RenderText real4$(CamRotL.Y), 304, 32
	.ELSE
		RenderText real4$(CamPos.X), 16, 32
		RenderText real4$(CamPos.Y), 112, 32
		RenderText real4$(CamPos.Z), 208, 32
		RenderText real4$(CamRot.Y), 304, 32
	.ENDIF
	RenderText real4$(PlrSpeed), 16, 56
	RenderText real4$(PlrSpeedScaled), 112, 56
	RenderText real4$(CamForward.X), 16, 80
	RenderText real4$(CamForward.Y), 112, 80
	RenderText real4$(CamForward.Z), 208, 80
	
	RenderText str$(FXAfterimageNow), 16, 104
	RenderText " AFTERIMAGE FRAMES", 32, 104
	
	RenderText "STACK:", 16, 128
	RenderText str$(psp), 112, 128
	IFDEF BP_TRACEABLE_HEAP
	RenderText "HEAP:", 16, 152
	RenderText str$(heapAllocated), 112, 152
	ENDIF
	RenderText "FPU:", 16, 176
	RenderText str$(rv(fpuGetStackTop)), 112, 176
	RenderText str$(PlrState), 16, 200
	RenderText ubyte$(MazeState), 48, 200
	.IF (Maze)
		invoke Maze_GetCellI, MazePlrPos.X, MazePlrPos.Y
		RenderText ubyte$(al), 16, 224
	.ENDIF
	
	
	pop bpFontHeight
	pop bpFontWidth
	invoke glDisable, GL_ALPHA_TEST
	ret
UI_DrawDebug ENDP
ENDIF

; Various UI elements
UI_Button PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, ButtonAlign:BPEnum
	LOCAL xFrom:SDWORD, boolRet:BPPtr
	
	inc UIID
	
	mov boolRet, FALSE
	bpMEM32 xFrom, X
	.IF (ButtonAlign == BP_ALIGN_CENTER)
		.IF (UISmallButtons)
			sub xFrom, UI_BTN_WS / 2
		.ELSE
			sub xFrom, UI_BTN_W / 2
		.ENDIF
	.ENDIF
	.IF (UISmallButtons)
		mov ecx, UI_BTN_WS
	.ELSE
		mov ecx, UI_BTN_W
	.ENDIF
	invoke UI_MouseFocus, xFrom, Y, ecx, UI_BTN_H, UIID
	
	; Draw background rect
	call glPushMatrix
	mov eax, X
	.IF (ButtonAlign == BP_ALIGN_CENTER)
		.IF (UISmallButtons)
			sub eax, UI_BTN_WS / 2
		.ELSE
			sub eax, UI_BTN_W / 2
		.ENDIF
	.ENDIF
	invoke glTranslatei, eax, Y, 0
	invoke glBindTexture, GL_TEXTURE_2D, 0
	.IF (UIDisabled)
		invoke glColor4fv, ADDR clGray
	.ELSE
		mov al, UIID
		.IF (UIPressed == al)
			invoke glColor4fv, ADDR clGray
		.ELSEIF (UIFocus == al)
			invoke glColor4fv, ADDR clLightGray
		.ELSE
			invoke glColor4fv, ADDR clWhite
		.ENDIF
	.ENDIF
	
	.IF (UISmallButtons)
		invoke UI_DrawRectangle, UI_BTN_WS, UI_BTN_H
	.ELSE
		invoke UI_DrawRectangle, UI_BTN_W, UI_BTN_H
	.ENDIF
	call glPopMatrix
	
	.IF !(UIDisabled)
		mov al, UIID
		.IF (UIFocus == al)
			.IF (UISmallButtons) && (UIButtonType == UI_BUTTON)
				mov UIFocusType, UI_BUTTON_SMALL
			.ELSE
				mbm UIFocusType, UIButtonType
			.ENDIF
		
			.IF (UIButtonJump)
				mov UIButtonJump, FALSE
				mov al, UIID
				.IF (UIComboboxMenu) && (al & 128)
					uiFindMenu:
					mov eax, Y
					sub eax, ScreenHalf.Y
					mov ecx, UIComboboxHeight
					shr ecx, 1
					add eax, ecx
					mov xFrom, eax
					
					mov ecx, UIComboboxHeight
					sub ecx, UI_BRD_M*2
					
					.IF !(rv(intInRange, eax, 0, ecx))
						.IF (xFrom < 0)
							mov eax, 1
						.ELSE
							mov eax, -1
						.ENDIF
						mov ecx, UI_BTN_H + UI_BTN_M
						imul ecx
						sub UIScroll, eax
						add Y, eax
						jmp uiFindMenu
					.ENDIF
				.ENDIF
			.ENDIF
			
			mov al, UIID
			.IF (InputUIConfirmT)
				mov UIPressed, al
			.ELSEIF (!InputUIConfirm) && (UIPressed == al)
				.IF (UIButtonType != UI_MAPPER)
					.IF (UIFocusType == UI_BUTTON) \
					|| (UIFocusType == UI_BUTTON_SMALL)
						mov UIFocus, 0
					.ENDIF
				.ENDIF
				mov UIPressed, 0
				mov boolRet, TRUE
			.ENDIF
		.ENDIF
	.ENDIF
	
	.IF (String)
		.IF (ButtonAlign == BP_ALIGN_LEFT)
			.IF (UISmallButtons)
				add X, UI_BTN_WS/2
			.ELSE
				add X, UI_BTN_W/2
			.ENDIF
		.ENDIF
		mov eax, UI_BTN_H
		fld bpFontHeight
		fistp xFrom
		sub eax, xFrom
		shr eax, 1
		add Y, eax
		.IF (UIDisabled)
			mov pax, OFFSET clDarkGray
			mov UIDisabled, FALSE
		.ELSE
			mov pax, OFFSET clBlack
		.ENDIF
		invoke glColor4fv, pax
		invoke UI_Text, String, X, Y, BP_ALIGN_CENTER, 0
	.ENDIF

	invoke glColor4fv, OFFSET clWhite
	mov pax, boolRet
	ret
UI_Button ENDP

UI_Checkbox PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, BoolPtr:BPPtr
	inc UIID
	
	push pbx
	
	mov bl, UIID
	
	sub X, UI_BTN_W/2
	
	.IF (UIDisabled)
		mov UIDisabled, FALSE
		invoke glColor4fv, OFFSET clGray
	.ELSE
		invoke UI_MouseFocus, X, Y, UI_BTN_W, UI_BTN_H, UIID
		
		.IF (UIFocus == bl)	
			mov UIFocusType, UI_CHECKBOX
			invoke glColor4fv, OFFSET clLightGray
			.IF (UIPressed == bl)
				invoke glColor4fv, OFFSET clGray
			.ENDIF
			
			.IF (InputUIConfirmT)
				mov UIPressed, bl
			.ELSEIF (!InputUIConfirm) && (UIPressed == bl)
				mov UIPressed, 0
				mov pax, BoolPtr
				.IF (BPBool PTR [pax])
					mov BPBool PTR [pax], FALSE
				.ELSE
					mov BPBool PTR [pax], TRUE
				.ENDIF
				invoke Settings_SetOption, BoolPtr
			.ENDIF
		.ELSE
			invoke glColor4fv, OFFSET clWhite
		.ENDIF
	.ENDIF
	
	call glPushMatrix
	invoke glBindTexture, GL_TEXTURE_2D, 0
	invoke glTranslatei, X, Y, 0
	invoke UI_DrawRectangle, UI_BTN_H, UI_BTN_H
	
	mov pax, BoolPtr
	.IF (BPBool PTR [pax])
		invoke glTranslatei, (UI_BTN_H - 16)/2, (UI_BTN_H - 16)/2, 0
		invoke glScalef, f(16), f(16), 0
		invoke glBindTexture, GL_TEXTURE_2D, TexUICircle
		invoke glEnable, GL_ALPHA_TEST
		invoke glCallList, ScreenQuad
		invoke glDisable, GL_ALPHA_TEST
	.ENDIF
	call glPopMatrix
	
	add X, UI_BTN_H + UI_BTN_M
	mov eax, UI_BTN_H
	fld bpFontHeight
	sub esp, 4
	fistp DWORD PTR [esp]
	pop ecx
	sub eax, ecx
	shr eax, 1
	add Y, eax
	invoke UI_Text, String, X, Y, BP_ALIGN_LEFT, 0
	
	pop pbx
	ret
UI_Checkbox ENDP

UI_Combobox PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, CBMenu:SDWORD
	push pbx
	xor pbx, pbx
	
	pushb UIButtonType
	mov UIButtonType, UI_COMBOBOX
	invoke UI_Button, String, X, Y, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu == -1)
			fld1
			fsub UIComboboxXLerp
			fstp UIComboboxXLerp
		.ELSEIF !(UIComboboxMenu)
			mov UIComboboxXLerp, 0
		.ENDIF
		
		bpMEM32 UIComboboxMenu, CBMenu
		mov UIFocus, 129
		mbm UIFocusBeforePopup, UIID
		mov pbx, TRUE

		mov UIComboboxCount, 0
		mov UIComboboxHeight, UI_BRD_M*2
		.IF (UIComboboxNames)
			invoke bpFree, bpDefHeap, 0, UIComboboxNames
			mov UIComboboxNames, 0
		.ENDIF
		mov UIComboboxSelected, 0
		mov UIScrollable, FALSE
	.ENDIF
	popb UIButtonType
	call glPushMatrix
	add X, UI_BTN_W/2 - 32
	add Y, (UI_BTN_H-16)/2
	invoke glTranslatei, X, Y, 0
	invoke glScalef, f(16), f(16), 0
	invoke glBindTexture, GL_TEXTURE_2D, TexUIArrow
	invoke glEnable, GL_ALPHA_TEST
	invoke glCallList, ScreenQuad
	invoke glDisable, GL_ALPHA_TEST
	call glPopMatrix
	
	mov pax, pbx
	pop pbx
	ret
UI_Combobox ENDP

; Copy string to UIComboboxNames
UI_ComboboxAdd PROC EXPORT String:BPPtr
	LOCAL offs:BPPtr
	
	.IF (UIComboboxNames)
		mov pax, UIComboboxCount
		shl pax, 5
		mov offs, pax
		add pax, 32
		invoke bpReAlloc, bpDefHeap, 0, UIComboboxNames, pax
		mov UIComboboxNames, pax
		add offs, pax
	.ELSE
		mov UIComboboxNames, rv(bpMalloc, bpDefHeap, 0, 32)
		mov offs, pax
	.ENDIF
	invoke RtlMoveMemory, offs, String, 32
	inc UIComboboxCount
	.IF (UIComboboxHeight < UI_BRD_M*2 + UI_BTN_H*UI_CB_MAX + UI_BTN_M*(UI_CB_MAX-1))
		.IF (UIComboboxHeight != UI_BRD_M*2)
			add UIComboboxHeight, UI_BTN_M
		.ENDIF
		add UIComboboxHeight, UI_BTN_H
	.ELSE
		mov UIScrollable, TRUE
	.ENDIF
	ret
UI_ComboboxAdd ENDP

UI_ComboboxChoose PROC EXPORT ItemID:BYTE
	dec ItemID
	and ItemID, 127
	SWITCH UIComboboxMenu
		CASE UICB_LANGUAGE
			movzx pax, ItemID
			shl pax, 5
			add pax, UILangs
			invoke RtlMoveMemory, ADDR SettingsMiscLanguage, pax, 32
			
			invoke WritePrivateProfileStringA, ADDR SettingsIniMisc, \
			ADDR SettingsIniLanguage, ADDR SettingsMiscLanguage, \
			ADDR SettingsIniPathAbs
			
			invoke Settings_SetOption, OFFSET SettingsMiscLanguage
			call UI_HandleMenuEscape
			
			invoke bpFree, bpDefHeap, 0, UILangs
			mov UILangs, 0
			
		CASE UICB_RESOLUTION
			movzx pax, ItemID
			shl pax, 3
			add pax, UIResolutions
			invoke Vector2Copy, ADDR SettingsGraphicsResolution, pax
			invoke Settings_SetOption, OFFSET SettingsGraphicsResolution
			call UI_HandleMenuEscape
			
			invoke bpFree, bpDefHeap, 0, UIResolutions
			mov UIResolutions, 0
		CASE UICB_DISPLAYMODE
			.IF (ItemID == 0)
				mov SettingsGraphicsWindowMode, BP_WINDOW_MODE_WINDOWED
				invoke Settings_SetOption, OFFSET SettingsGraphicsWindowMode
			.ELSEIF (ItemID == 1)
				mov SettingsGraphicsWindowMode, BP_WINDOW_MODE_FULLSCREEN
				invoke Settings_SetOption, OFFSET SettingsGraphicsWindowMode
			.ELSEIF (ItemID == 2)
				mov SettingsGraphicsWindowMode, BP_WINDOW_MODE_FULLSCREEN_EX
				invoke Settings_SetOption, OFFSET SettingsGraphicsWindowMode
			.ENDIF
			call UI_HandleMenuEscape
		CASE UICB_DISPLAYDEV
			movzx pax, ItemID
			shl pax, 2
			add pax, UIDisplays
			bpMEM32 SettingsGraphicsDisplay, DWORD PTR [pax]
			invoke Settings_SetOption, OFFSET SettingsGraphicsDisplay
			call UI_HandleMenuEscape
			
			invoke bpFree, bpDefHeap, 0, UIDisplays
			mov UIDisplays, 0
		CASE UICB_MSAA
			movzx pax, ItemID
			shl pax, 2
			add pax, UIMSAA
			bpMEM32 SettingsGraphicsMSAA, DWORD PTR [pax]
			invoke Settings_SetOption, OFFSET SettingsGraphicsMSAA
			call UI_HandleMenuEscape
			
			mov UIPopupMenu, UIPP_RESTART
			
			invoke bpFree, bpDefHeap, 0, UIMSAA
			mov UIMSAA, 0
		CASE UICB_PIXELIZATION
			.IF (ItemID == 0)
				mov SettingsGraphicsPixelization, 0
				invoke Settings_SetOption, OFFSET SettingsGraphicsPixelization
			.ELSEIF (ItemID == 1)
				mov SettingsGraphicsPixelization, 2
				invoke Settings_SetOption, OFFSET SettingsGraphicsPixelization
			.ELSEIF (ItemID == 2)
				mov SettingsGraphicsPixelization, 3
				invoke Settings_SetOption, OFFSET SettingsGraphicsPixelization
			.ENDIF
			call UI_HandleMenuEscape
			
		CASE UICB_POSTERIZATION
			movzx eax, ItemID
			bpMEM32 SettingsGraphicsPosterization, eax
			call UI_HandleMenuEscape
	ENDSW
	ret
UI_ComboboxChoose ENDP

UI_ComboboxJumpToSelected PROC EXPORT
	.IF (UIComboboxSelected) && (UIScrollable)
		mbm UIFocus, UIComboboxSelected
		mov UIButtonJump, TRUE
	.ENDIF
	ret
UI_ComboboxJumpToSelected ENDP

UI_ComboboxHas PROC EXPORT String:BPPtr
	LOCAL has:BPPtr
	
	mov has, FALSE
	push pbx
	xor pbx, pbx
	.WHILE (pbx < UIComboboxCount)
		mov pdx, pbx
		shl pdx, 5
		add pdx, UIComboboxNames
		
		mov pcx, String
		
		cmpLoop:
		mov al, BYTE PTR [pcx]
		.IF (BYTE PTR [pdx] != al)
			inc pbx
			.CONTINUE
		.ELSEIF (BYTE PTR [pdx] == 0)
			mov has, TRUE
			.BREAK
		.ENDIF
		inc pcx
		inc pdx
		jmp cmpLoop
		
		inc pbx
	.ENDW
	pop pbx
	mov pax, has
	ret
UI_ComboboxHas ENDP

UI_Edit PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, MaxLen:DWORD, \
Numeric:BPBool, Caption:BPPtr
	LOCAL xFrom:SDWORD, yFrom:SDWORD
	
	pushb UIButtonType
	mov UIButtonType, UI_EDIT	
	
	mov eax, X
	sub eax, UI_BTN_W/2
	mov xFrom, eax
	mov eax, Y
	mov yFrom, eax
	
	push bpFontWidth
	push bpFontHeight
	FontSize 3, 6
	invoke glColor4fv, OFFSET clWhite
	invoke UI_Text, Caption, xFrom, yFrom, BP_ALIGN_LEFT, 0
	pop bpFontHeight
	pop bpFontWidth
	
	add Y, (UI_EDIT_H - UI_BTN_H)
	invoke UI_Button, String, X, Y, BP_ALIGN_CENTER
	
	mov al, UIID
	.IF (UIFocus == al)
		mov UIEditStrLen, rv(StrLength, String)
		mov UIEditCurPos, rv(intClamp, UIEditCurPos, 0, UIEditStrLen)
		
		fild UIEditStrLen
		fmul f(0.5)
		fisubr UIEditCurPos
		fmul bpFontWidth
		fmul bpFontSpacing
		fiadd X
		fistp xFrom
		mov eax, Y
		add eax, (UI_BTN_H-UI_EDIT_CH)/2
		mov yFrom, eax
		
		call glPushMatrix
		invoke glBindTexture, GL_TEXTURE_2D, 0
		invoke glColor3fv, ADDR clBlack
		invoke glTranslatei, xFrom, yFrom, 0
		invoke glScalef, f(2), f(%(UI_EDIT_CH)), f(1)
		invoke glCallList, ScreenQuad
		invoke glColor3fv, ADDR clWhite
		call glPopMatrix
		
		; Input passed to UI_EditInput from OnInput
		bpMPM UIEditStrPtr, String
		bpMEM32 UIEditStrMaxLen, MaxLen
		mbm UIEditNumeric, Numeric
	.ENDIF
	
	popb UIButtonType
	ret
UI_Edit ENDP

UI_EditInput PROC EXPORT Keycode:DWORD
	LOCAL valid:BPBool
	mov valid, FALSE
	
	; Decode (this is bad, but fuck it)
	SWITCH Keycode
		CASE 46
			mov Keycode, 127	; Del
		CASE 189
			mov Keycode, '-'
		CASE 190
			mov Keycode, '.'
	ENDSW
	.IF !(Keys[VK_SHIFT]) && !(CapsLock)
		.IF (Keycode >= 65) && (Keycode <= 90)
			add Keycode, 32
		.ENDIF
	.ENDIF
	
	.IF (Keycode >= 45) && (Keycode <= 57)
		mov valid, TRUE
	.ENDIF
	.IF !(UIEditNumeric)
		.IF ((Keycode >= 65) && (Keycode <= 90)) || (Keycode == 32) \
		|| ((Keycode >= 97) && (Keycode <= 122))
			mov valid, TRUE
		.ENDIF
	.ENDIF
	mov UIEditStrLen, rv(StrLength, UIEditStrPtr)
	
	mov pax, UIEditStrPtr
	mov pcx, UIEditCurPos
	.IF (valid)
		mov pdx, UIEditStrLen
		inc pdx
		.IF (pdx < UIEditStrMaxLen)
			add pax, pcx
			mov pcx, pax
			inc pcx
			mov pdx, UIEditStrLen
			add pdx, UIEditStrPtr
			sub pdx, pax
			inc pdx
			push pax
			invoke RtlMoveMemory, pcx, pax, pdx
			pop pax
			mov pcx, Keycode
			mov BYTE PTR [pax], cl
			inc UIEditCurPos
		.ENDIF
	.ELSEIF (Keycode == 127) && (pcx < UIEditStrLen)
		add pax, pcx
		mov pdx, UIEditStrLen
		add pdx, UIEditStrPtr
		sub pdx, pax
		mov pcx, pax
		inc pcx
		invoke RtlMoveMemory, pax, pcx, pdx
		mov pax, UIEditStrPtr

		print "Del", 13, 10
	.ELSEIF (Keycode == 8) && (pcx)
		add pax, pcx
		dec pax
		mov pdx, UIEditStrLen
		add pdx, UIEditStrPtr
		sub pdx, pax
		mov pcx, pax
		inc pcx
		invoke RtlMoveMemory, pax, pcx, pdx
		mov pax, UIEditStrPtr
		dec UIEditCurPos
		print "Backspace", 13, 10
	.ENDIF
	
	print str$(Keycode), 9
	print str$(UIEditStrLen), 9
	print str$(UIEditCurPos), 13, 10
	ret
UI_EditInput ENDP

UI_Icon PROC EXPORT X:SDWORD, Y:SDWORD, Texture:DWORD, Overlay:DWORD
	LOCAL boolRet:BPPtr
	
	inc UIID
	
	mov boolRet, FALSE
	invoke UI_MouseFocus, X, Y, UI_ICON_W, UI_ICON_W, UIID
	call glPushMatrix
	invoke glTranslatei, X, Y, 0
	invoke glBindTexture, GL_TEXTURE_2D, Texture
	
	.IF (UIDisabled)
		invoke glColor4fv, ADDR clBlack
	.ELSE
		mov al, UIID
		.IF (UIPressed == al)
			invoke glColor4fv, ADDR clGray
		.ELSEIF (UIFocus == al)
			invoke glColor4fv, ADDR clLightGray
		.ELSE
			invoke glColor4fv, ADDR clWhite
		.ENDIF
	.ENDIF
	
	invoke UI_DrawRectangle, UI_ICON_W, UI_ICON_W
	
	.IF (Overlay)
		invoke glBindTexture, GL_TEXTURE_2D, Overlay
		invoke UI_DrawRectangle, UI_ICON_W, UI_ICON_W
	.ENDIF
	
	call glPopMatrix
	
	.IF (UIDisabled)
		mov UIDisabled, FALSE
	.ELSE
		mov al, UIID
		.IF (UIFocus == al)
			mov UIFocusType, UI_ICON
		
			.IF (InputUIConfirmT)
				mov UIPressed, al
			.ELSEIF (!InputUIConfirm) && (UIPressed == al)
				mov UIPressed, 0
				mov boolRet, TRUE
			.ENDIF
		.ENDIF
	.ENDIF
	invoke glColor4fv, OFFSET clWhite
	mov pax, boolRet
	ret
UI_Icon ENDP

UI_HR PROC EXPORT X:SDWORD, Y:SDWORD
	sub X, UI_BTN_W/2
	add Y, (UI_HR_H - UI_HR_T)/2
	
	call glPushMatrix
	invoke glTranslatei, X, Y, 0
	invoke glScalei, UI_BTN_W, UI_HR_T, 1
	invoke glBindTexture, GL_TEXTURE_2D, 0
	invoke glColor4fv, OFFSET clGray
	invoke glCallList, ScreenQuad
	call glPopMatrix
	invoke glColor4fv, OFFSET clWhite
	ret
UI_HR ENDP

UI_KeyMapper PROC EXPORT BindType:BPEnum, X:SDWORD, Y:SDWORD, MapPtr:BPPtr, \
ActionStrPtr:BPPtr
	pushb UIButtonType
	mov UIButtonType, UI_MAPPER
	invoke UI_Button, 0, X, Y, BP_ALIGN_CENTER
	.IF (al)
		mbm UIBinding, BindType
		bpMEM32 UIBindAction, MapPtr
		bpMEM32 UIBindStr, ActionStrPtr
		mbm UIFocusBeforePopup, UIFocus
		mov UIPopupMenu, UIPP_BIND
	.ENDIF
	popb UIButtonType
	call glPushMatrix
	sub X, 4*UI_SCALE
	add Y, (UI_BTN_H-8*UI_SCALE)/2
	invoke glTranslatei, X, Y, 0
	invoke glScalef, f(%(8*UI_SCALE)), f(%(8*UI_SCALE)), FLT_1
	mov pax, MapPtr
	movzx pax, BYTE PTR [pax]
	shl pax, 2
	.IF (BindType == BIND_KEY_MOUSE)
		mov pax, FntKeys[pax]
	.ELSEIF (BindType == BIND_JOYSTICK)
		.IF (XInput)
			mov pax, FntXB[pax]
		.ELSE
			mov pax, FntPS[pax]
		.ENDIF
	.ENDIF
	invoke glBindTexture, GL_TEXTURE_2D, pax
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	invoke glCallList, ScreenQuad
	invoke glDisable, GL_BLEND
	call glPopMatrix
	ret
UI_KeyMapper ENDP

UI_Scrollbar PROC EXPORT X:SDWORD, Y:SDWORD, Height:SDWORD
	LOCAL yPos:SDWORD
	
	mov UIScroll, rv(intClamp, UIScroll, 0, UIScrollLimit)
	
	; fucking insanity down here I don't know what these calculations are
	call glPushMatrix
	invoke glTranslatei, X, Y, 0
	invoke glColor4fv, OFFSET clDarkGray
	mov eax, Height
	sub eax, UI_BRD_M*2
	invoke UI_DrawRectangle, UI_SLD_H, eax
	invoke glColor4fv, OFFSET clWhite
	
	; Convert UIScroll into scrollbar tack position somehow???
	.IF (UIScrollLimit)	; Check for 0 to not trigger c0000090...
		fild UIScroll
		fidiv UIScrollLimit
		fild Height	; ...which gets triggered here??
		push UI_SLD_T*3 + UI_BRD_M*2	; UI_SLD_T*3 is scroll tack height
		fisub BPPtr PTR [psp]
		pop pax
		fmul
		fistp yPos
	.ENDIF
	mov eax, -(UI_SLD_T/2 - UI_SLD_H/2)	; what the fuck
	invoke glTranslatei, eax, yPos, 0
	
	; Check if mouse is in range of the scrollbar line
	mov eax, X
	sub eax, (UI_SLD_T/2 - UI_SLD_H/2)
	mov ecx, eax
	add ecx, UI_SLD_T
	invoke intInRange, UIMouseScaled.X, eax, ecx
	.IF (al)
		mov eax, Y
		;mov ecx, Height
		;shr ecx, 1
		;sub eax, ecx
		;add eax, UI_BRD_M
		mov ecx, eax
		add ecx, Height
		sub ecx, UI_BRD_M*2
		invoke intInRange, UIMouseScaled.Y, eax, ecx
		.IF (al)
			.IF (!UIScrollPressed)
				invoke glColor4fv, OFFSET clLightGray
				.IF (Keys[VK_LBUTTON])
					mov UIScrollPressed, TRUE
				.ENDIF
			.ENDIF
		.ENDIF
	.ENDIF
	
	.IF (UIScrollPressed)
		invoke glColor4fv, OFFSET clGray
		
		fild UIMouseScaled.Y
		fisub Y
		push (UI_SLD_T*3)/2 + UI_BRD_M
		fisub BPPtr PTR [psp]
		pop pax
		;fild Height
		;fmul f(0.5)
		;fadd
		fild Height
		push UI_SLD_T*3 + UI_BRD_M*2	; UI_SLD_T*3 is scroll tack height
		fisub BPPtr PTR [psp]
		pop pax
		fdiv
		fimul UIScrollLimit
		fistp UIScroll
		; shut up. it works. don't fucking touch a thing
		
		.IF !(Keys[VK_LBUTTON])
			mov UIScrollPressed, FALSE
		.ENDIF
	.ENDIF
	
	invoke UI_DrawRectangle, UI_SLD_T, UI_SLD_T*3
	invoke glColor4fv, OFFSET clWhite
	call glPopMatrix
	
	mov UIScroll, rv(intClamp, UIScroll, 0, UIScrollLimit)
	ret
UI_Scrollbar ENDP

UI_Slider PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, ValuePtr:BPPtr
	LOCAL xFrom:SDWORD, yFrom:SDWORD, boolRet:BPPtr, flVal:REAL4
	
	inc UIID
	
	mov boolRet, FALSE
	push pbx
	mov bl, UIID
	
	mov eax, X
	sub eax, UI_BTN_W/2
	mov xFrom, eax
	mov eax, Y
	mov yFrom, eax
	
	push bpFontWidth
	push bpFontHeight
	FontSize 3, 6
	invoke glColor4fv, OFFSET clWhite
	invoke UI_Text, String, xFrom, yFrom, BP_ALIGN_LEFT, 0
	
	; Draw value text
	.IF (UISliderDispVal)
		mov pax, UISliderDispVal
		mov UISliderDispVal, 0
	.ELSE
		mov pax, ValuePtr
	.ENDIF
	
	.IF (UISliderZeros)
		mov eax, REAL4 PTR [pax]
		mov pcx, real4$(eax)
		push pcx
		invoke StrLength, pcx
		pop pcx
		IFDEF BP_WININC
			; Dirty _gcvt tricks (add suppressed trailing)
			.IF (pax < 2)
				mov BYTE PTR [pcx+1], '.'
			.ENDIF
			.IF (pax < 3)
				mov BYTE PTR [pcx+2], '0'
			.ENDIF
			.IF (pax < 4)
				mov BYTE PTR [pcx+3], '0'
			.ENDIF
		ENDIF
		mov BYTE PTR [pcx+4], 0	; Keep fixed length of 4
	.ELSE
		fld REAL4 PTR [pax]
		fistp flVal
		mov pcx, sdword$(flVal)
	.ENDIF
	mov eax, xFrom
	add eax, UI_BTN_W
	invoke UI_Text, pcx, eax, yFrom, BP_ALIGN_RIGHT, 0
	pop bpFontHeight
	pop bpFontWidth
	
	mov eax, Y
	add eax, (UI_BTN_H - UI_SLD_T) + (UI_SLD_T/2 - UI_SLD_H/2)
	mov yFrom, eax
	call glPushMatrix
	invoke glTranslatei, xFrom, yFrom, 0
	invoke glBindTexture, GL_TEXTURE_2D, 0
	invoke glColor4fv, OFFSET clDarkGray
	invoke UI_DrawRectangle, UI_BTN_W, UI_SLD_H
	invoke glColor4fv, OFFSET clWhite
	call glPopMatrix
	
	invoke UI_MouseFocus, xFrom, Y, UI_BTN_W, UI_BTN_H, bl
	
	.IF (UIDisabled)
		invoke glColor4fv, OFFSET clGray
		mov UIDisabled, FALSE
	.ELSE
		.IF (UIFocus == bl)	
			mov UIFocusType, UI_SLIDER
			invoke glColor4fv, OFFSET clLightGray
			.IF (UIPressed == bl)
				invoke glColor4fv, OFFSET clGray
				
				; dark wizardry in these calculations
				mov eax, UIMouseScaled.X
				sub eax, xFrom
				sub eax, UI_SLD_T/2
				push eax
				fild DWORD PTR [psp]	
				push UI_BTN_W - UI_SLD_T
				fidiv DWORD PTR [psp]
				add psp, SIZEOF BPPtr*2
				fld UISliderRange[4]	; Val * (Max - Min) + Min
				fsub UISliderRange[0]
				fmul
				fadd UISliderRange[0]
				mov pcx, ValuePtr
				fstp REAL4 PTR [pcx]
				mov REAL4 PTR [pcx], \
				rv(flClamp, REAL4 PTR [pcx], UISliderRange[0], UISliderRange[4])
				mov boolRet, TRUE
			.ENDIF
			
			.IF (InputUILeft || InputUIRight)
				.IF (UISliderZeros)
					fld UISliderStep
					fadd deltaUnscaled
					fstp UISliderStep
				.ELSE
					fld1
					fdiv deltaUnscaled
					fstp UISliderStep
				.ENDIF
				mov boolRet, TRUE
			.ELSE
				bpMEM32 UISliderStep, f(0.5)
			.ENDIF
			
			.IF (InputUILeft)
				mov pcx, ValuePtr
				fld REAL4 PTR [pcx]
				fld UISliderStep
				fmul deltaUnscaled
				fsub
				fstp REAL4 PTR [pcx]
				mov REAL4 PTR [pcx], \
				rv(flClamp, REAL4 PTR [pcx], UISliderRange[0], UISliderRange[4])
				
				.IF !(UISliderZeros)
					mov InputUILeft, FALSE
				.ENDIF
			.ELSEIF (InputUIRight)
				mov pcx, ValuePtr
				fld REAL4 PTR [pcx]
				fld UISliderStep
				fmul deltaUnscaled
				fadd
				fstp REAL4 PTR [pcx]
				mov REAL4 PTR [pcx], \
				rv(flClamp, REAL4 PTR [pcx], UISliderRange[0], UISliderRange[4])
				
				.IF !(UISliderZeros)
					mov InputUIRight, FALSE
				.ENDIF
			.ENDIF
			
			.IF (Keys[VK_LBUTTON] && InputUIConfirmT)
				mov UIPressed, bl
			.ELSEIF !(Keys[VK_LBUTTON]) && (UIPressed == bl)
				mov UIPressed, 0
			.ENDIF
		.ENDIF
	.ENDIF
	pop pbx
	
	call glPushMatrix
	sub yFrom, UI_SLD_T/2 - UI_SLD_H/2
	mov pax, ValuePtr
	fld REAL4 PTR [pax]
	fsub UISliderRange[0]
	fld UISliderRange[4]
	fsub UISliderRange[0]
	fdiv
	push UI_BTN_W - UI_SLD_T
	fimul DWORD PTR [psp]
	fistp DWORD PTR [psp]
	pop eax
	add xFrom, eax
	
	invoke glTranslatei, xFrom, yFrom, 0
	invoke UI_DrawRectangle, UI_SLD_T, UI_SLD_T
	call glPopMatrix
	
	invoke glColor4fv, OFFSET clWhite
	mov pax, boolRet
	ret
UI_Slider ENDP

UI_Text PROC EXPORT String:BPPtr, X:SDWORD, Y:SDWORD, HorAlign:BPEnum, \
VerAlign:BPEnum
	invoke glEnable, GL_ALPHA_TEST
	.IF (UIShadow)
		sub psp, 16
		invoke glGetFloatv, GL_CURRENT_COLOR, psp
		invoke glColor4fv, ADDR clBlack
		add X, UI_SCALE
		add Y, UI_SCALE
		invoke bpRenderText, String, X, Y, HorAlign, VerAlign
		sub X, UI_SCALE
		sub Y, UI_SCALE
		call glColor4f
	.ENDIF
	invoke bpRenderText, String, X, Y, HorAlign, VerAlign
	invoke glDisable, GL_ALPHA_TEST
	ret
UI_Text ENDP

UI_TextInput PROC EXPORT String:BPPtr, InputKey:BPPtr, InputJ:BPPtr, X:SDWORD, \
Y:SDWORD, HorAlign:BPEnum, VerAlign:BPEnum
	LOCAL inPos:BPPtr
	
	call glPushMatrix
	.IF (InputMethod == INPUT_KEYBOARD_MOUSE)
		mov pax, InputKey
		shl pax, 2
		mov pax, FntKeys[pax]
	.ELSE
		mov pax, InputJ
		shl pax, 2
		.IF (XInput)
			mov pax, FntXB[pax]
		.ELSE
			mov pax, FntPS[pax]
		.ENDIF
	.ENDIF
	invoke glBindTexture, GL_TEXTURE_2D, pax

	mov pax, String
	.WHILE (BYTE PTR [pax])
		.IF (BYTE PTR [pax] == '_') || (BYTE PTR [pax] == 16)
			mov BYTE PTR [pax], 16
			mov inPos, pax
		.ENDIF
		inc pax
	.ENDW
	mov pcx, String
	sub pax, pcx	; Get length
	sub inPos, pcx	; Get local _pos
	.IF (HorAlign == BP_ALIGN_CENTER)	; idfk some magic calculations again
		shl inPos, 1	; _pos * 2
		sub pax, inPos	; Length - _pos
		neg pax			; to subr
	.ELSE
		mov pax, inPos
	.ENDIF
	
	push pax
	fild BPPtr PTR [psp]
	fmul bpFontWidth
	fmul bpFontSpacing
	.IF (HorAlign == BP_ALIGN_CENTER)
		fmul f(0.5)
	.ENDIF
	fiadd X
	fistp REAL4 PTR [psp]
	pop pcx
	mov eax, Y
	.IF (VerAlign == BP_ALIGN_CENTER)
		sub eax, 4*UI_SCALE
	.ELSEIF (VerAlign == BP_ALIGN_BOTTOM)
		sub eax, 8*UI_SCALE
	.ENDIF
	invoke glTranslatei, ecx, eax, 0
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	invoke glScalef, f(%(8*UI_SCALE)), f(%(8*UI_SCALE)), FLT_1
	invoke glCallList, ScreenQuad
	invoke glDisable, GL_BLEND
	call glPopMatrix
	
	invoke UI_Text, String, X, Y, HorAlign, VerAlign
	ret
UI_TextInput ENDP


UI_DrawComboboxMenu PROC EXPORT
	LOCAL menuHeight:DWORD, actualHeight:DWORD
	LOCAL xOffset:DWORD, yOffset:DWORD
	
	invoke glEnable, GL_STENCIL_TEST
	invoke glStencilFunc, GL_ALWAYS, 1, 0FFh
	invoke glStencilMask, 0FFh
	invoke glClear, GL_STENCIL_BUFFER_BIT
	
	call glPushMatrix	; Bounding box
	invoke glColorMask, GL_FALSE, GL_FALSE, GL_FALSE, GL_FALSE
	
	UI_MENU_CB_WIDTH	EQU UI_BTN_W + UI_BRD_M*2
	
	mov ebx, ScreenHalf.Y
	mov eax, UIComboboxHeight
	shr eax, 1	; /2
	sub ebx, eax
	invoke glTranslatei, ScreenHalf.X, ebx, 0
	mov eax, UI_MENU_CB_WIDTH
	.IF (UIScrollable)
		add eax, UI_SLD_H*2
	.ENDIF
	invoke UI_DrawRectangle, eax, UIComboboxHeight
	invoke glColorMask, GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE
	call glPopMatrix
	
	bpMEM32 xOffset, ScreenHalf.X
	add xOffset, UI_BRD_M
	add ebx, UI_BRD_M
	
	.IF (UIScrollable)	; Scrollbar
		mov eax, ScreenHalf.X
		add eax, UI_MENU_CB_WIDTH
		invoke UI_Scrollbar, eax, ebx, UIComboboxHeight
	.ENDIF
	
	invoke glStencilFunc, GL_EQUAL, 1, 0FFh
	invoke glStencilMask, 0
	xor pcx, pcx
	.WHILE (pcx < UIComboboxCount)
		push pcx
		
		shl pcx, 5
		add pcx, UIComboboxNames
		mov edx, ebx
		.IF (UIScrollable)
			sub edx, UIScroll
		.ENDIF
		mov yOffset, edx
		invoke UI_Button, pcx, xOffset, yOffset, BP_ALIGN_LEFT
		.IF (pax)
			invoke UI_ComboboxChoose, UIID
		.ENDIF
		
		mov al, UIComboboxSelected
		.IF (al == UIID)
			invoke glBindTexture, GL_TEXTURE_2D, TexUICircle
			call glPushMatrix
			mov eax, xOffset
			add eax, UI_BTN_W - 32
			add yOffset, (UI_BTN_H-16)/2
			invoke glTranslatei, eax, yOffset, 0
			invoke glScalef, f(16), f(16), 0
			invoke glEnable, GL_ALPHA_TEST
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_ALPHA_TEST
			call glPopMatrix
		.ENDIF
		
		add ebx, UI_BTN_H + UI_BTN_M
		
		pop pcx
		inc pcx
	.ENDW
	sub ebx, ScreenHalf.Y
	mov eax, UIComboboxHeight
	shr eax, 1
	sub eax, UI_BRD_M - UI_BTN_M
	sub ebx, eax
	mov UIScrollLimit, ebx
	
	invoke glDisable, GL_STENCIL_TEST
	ret
UI_DrawComboboxMenu ENDP

UI_DrawFullscreen PROC EXPORT Alpha:REAL4
	invoke glEnable, GL_BLEND
	call glPushMatrix
	.IF (SettingsGraphicsUIScale != FLT_1)
		call glLoadIdentity
	.ENDIF
	invoke glScalef, ScreenSizeF.X, ScreenSizeF.Y, f(1)
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	invoke glBindTexture, GL_TEXTURE_2D, 0
	invoke glColor4f, 0, 0, 0, Alpha
	invoke glCallList, ScreenQuad
	call glPopMatrix
	invoke glDisable, GL_BLEND
	invoke glColor4fv, ADDR clWhite
	ret
UI_DrawFullscreen ENDP

UI_DrawLeaderboard PROC EXPORT
	LOCAL xLeft:DWORD, xFace:DWORD, xRight:DWORD, yFrom:DWORD, alpha[2]:REAL4
	
	mov eax, ScreenHalf.X
	shr eax, 1	; /2
	mov xFace, eax
	add eax, UI_BTN_H
	mov xLeft, eax
	mov eax, ScreenHalf.X
	shr eax, 1	; /2
	add eax, ScreenHalf.X
	mov xRight, eax
	
	mov eax, NetPlayersCount
	mov ecx, UI_BTN_H + UI_BTN_M
	mul ecx
	sub eax, UI_BTN_M
	add eax, UI_BTN_H + UI_HR_H
	shr eax, 1	; /2
	mov ecx, ScreenHalf.Y
	sub ecx, eax
	mov yFrom, ecx
	
	invoke UI_Text, StrLayerNumber, ScreenHalf.X, yFrom, BP_ALIGN_CENTER, 0
	add yFrom, UI_BTN_H
	
	invoke UI_HR, ScreenHalf.X, yFrom
	add yFrom, UI_HR_H
	
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	fld f(6)
	fsub PlrStateTimer
	fstp alpha[0]
	xor pbx, pbx
	.WHILE (pbx < NET_MAX_PLAYERS)
		.IF (NetLeaderboard[pbx] == -1)
			.BREAK
		.ENDIF
		
		mov alpha[4], rv(flClamp, alpha[0], 0, f(1))
		
		call glPushMatrix
		fld alpha[4]
		fmul st, st
		fsubr f(1)
		fmul f(%(-UI_BTN_H))
		sub psp, SIZEOF BPPtr
		fstp REAL4 PTR [psp]
		pop pax
		invoke glTranslatef, 0, pax, 0
		
		call glPushMatrix
		invoke glTranslatei, xFace, yFrom, 1
		invoke glScalei, UI_TXT_H, UI_TXT_H, 1
		invoke glEnable, GL_ALPHA_TEST
		invoke glBindTexture, GL_TEXTURE_2D, TexPlrHead
		
		movzx eax, NetLeaderboard[pbx]
		invoke Net_FindPlrByID, eax
		invoke Net_SetColorBySkin, NetPlayers[pax].Skin, alpha[4]

		invoke glCallList, ScreenQuad
		invoke glDisable, GL_ALPHA_TEST
		call glPopMatrix
		
		;invoke Net_SetColorBySkin, 0, alpha[4]
		invoke glColor4f, FLT_1, FLT_1, FLT_1, alpha[4]
		
		movzx pax, NetLeaderboard[pbx]
		shl pax, NetPlayerShift
		push pax
		invoke UI_Text, ADDR NetPlayers[pax].Username, xLeft, yFrom, \
		BP_ALIGN_LEFT, 0
		pop pax
		invoke UI_Text, str$(NetPlayersV[pax].Score), xRight, yFrom, \
		BP_ALIGN_RIGHT, 0
		
		.IF (pbx >= NetPlayersAlive)
			mov pax, StrNetDead
		.ELSE
			mov pax, pbx
			shl pax, BPPtrShift
			add pax, OFFSET StrNet1st
			mov pax, BPPtr PTR [pax]
		.ENDIF
		invoke UI_Text, pax, ScreenHalf.X, yFrom, BP_ALIGN_CENTER, 0
			
		call glPopMatrix
		
		add yFrom, UI_BTN_H + UI_BTN_M
		fld alpha[0]
		fsub f(0.2)
		fstp alpha[0]
		inc pbx
	.ENDW
	invoke glDisable, GL_BLEND
	ret
UI_DrawLeaderboard ENDP

UI_DrawMenuExtraInspect PROC EXPORT
	LOCAL flVal:REAL4
	
	.IF (MazeNote & 16)
		.IF (InputUIConfirm)
			call UI_HandleMenuEscape
		.ENDIF
	.ELSE
		mov UIID, 1
		mov ebx, UIScreenScaled.W
		sub ebx, UI_BTN_H + UI_BTN_M
		invoke UI_Button, StrMenuBack, ScreenHalf.X, ebx, BP_ALIGN_CENTER
		.IF (al)
			call UI_HandleMenuEscape
		.ENDIF
		
		.IF (UIFocus != 2)
			.IF (InputUIConfirmT)
				mov flVal, rv(flRandRange, f(0.9), f(1.1))
				fld UIPlushSqueak[4]
				fadd f(0.5)
				fstp UIPlushSqueak[4]
				fld UIPlushSqueak[0]
				fmul f(2)
				fadd flVal
				fstp flVal
				invoke alSourcef, SndSqueak, AL_PITCH, flVal
				invoke alSourcePlay, SndSqueak
			.ENDIF
			.IF (InputUIConfirm)
				fld InputLook.Y
				fmul deltaUnscaled
				fmul f(64)
				fadd UIPlushVel.X
				fstp UIPlushVel.X
				fld InputLook.X
				fmul deltaUnscaled
				fmul f(64)
				fadd UIPlushVel.Y
				fstp UIPlushVel.Y
				invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_LOCKED
			.ELSE
				invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_VISIBLE
			.ENDIF
		.ENDIF
		
		invoke Vector2Lerp, ADDR UIPlushVel, ADDR Vector2Zero, deltaTime
		invoke Vector2Add, ADDR UIPlushRot, ADDR UIPlushVel
		
		fld UIPlushRot.X
		fmul D2R
		fcos
		fchs
		fmul f(0.2)
		fstp UIPlushPos.Y
	.ENDIF
	ret
UI_DrawMenuExtraInspect ENDP

UI_DrawMenuExtras PROC EXPORT
	LOCAL xFrom:SDWORD
	
	UI_MENU_EXTRAS_WIDTH	EQU UI_ICON_W*7 + UI_BTN_M*6
	UI_MENU_EXTRAS_HEIGHT	EQU UI_ICON_W*4 + UI_BTN_M*3 + UI_HR_H + UI_BTN_H
	
	mov eax, ScreenHalf.X
	sub eax, UI_MENU_EXTRAS_WIDTH/2
	mov xFrom, eax
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_EXTRAS_HEIGHT/2
	
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	push xFrom
	uiNoteNum = 0
	mov UIShadow, TRUE
	REPEAT 18
		IF uiNoteNum LE 6
			.IF !(MazeCollectibles & 1 shl uiNoteNum)
				mov UIDisabled, TRUE
			.ENDIF
			invoke UI_Icon, xFrom, ebx, TexPaper, 0
			.IF (pax)
				mov MazeNote, uiNoteNum+1 or 16
				mov UIState, UI_STATE_MENU_EXTRA_INSPECT
			.ENDIF
			uiNoteNumStr CATSTR <'>,%(uiNoteNum+1),<'>
			invoke UI_Text, s(uiNoteNumStr), xFrom, ebx, 0, 0
		ELSEIF uiNoteNum LE 17
			.IF !(MazeCollectibles & 1 shl uiNoteNum)
				mov UIDisabled, TRUE
			.ENDIF
			invoke UI_Icon, xFrom, ebx, TexPaperVebra, TexDraw[(uiNoteNum-7)*4]
			.IF (pax)
				mov MazeNote, uiNoteNum-7 or 48
				mov UIState, UI_STATE_MENU_EXTRA_INSPECT
			.ENDIF
		ENDIF
		add xFrom, UI_ICON_W + UI_BTN_M
		uiNoteNum = uiNoteNum + 1
		IF ((uiNoteNum MOD 7) EQ 0)
			pop xFrom
			push xFrom
			add ebx, UI_ICON_W + UI_BTN_M
		ENDIF
	ENDM
	pop xFrom
	add ebx, UI_ICON_W + UI_BTN_M
	uiNoteNum = MAZE_COLLECTIBLE_PLUSHIES
	REPEAT 4
		.IF !(MazeCollectibles & 1 shl (uiNoteNum))
			mov UIDisabled, TRUE
		.ENDIF
		invoke UI_Icon, xFrom, ebx, TexPlIcon[(uiNoteNum-MAZE_COLLECTIBLE_PLUSHIES)*4], 0
		.IF (pax)
			mov UIPlush, uiNoteNum-MAZE_COLLECTIBLE_PLUSHIES+1
			invoke Vector3Set, ADDR UIPlushPos, 0, f(-0.2), f(-0.5)
			invoke Vector2Set, OFFSET UIPlushSqueak, 0, 0
			invoke Vector2Copy, ADDR UIPlushVel, ADDR Vector2Zero
			invoke Vector2Copy, ADDR UIPlushRot, ADDR Vector2Zero
			mov UIPlushColor.W, FLT_1
			mov UIState, UI_STATE_MENU_EXTRA_INSPECT
		.ENDIF
		add xFrom, UI_ICON_W + UI_BTN_M
		uiNoteNum = uiNoteNum + 1
	ENDM
	mov UIShadow, FALSE
	invoke glDisable, GL_BLEND
	add ebx, UI_ICON_W
	
	invoke UI_HR, ScreenHalf.X, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuBack, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	ret
UI_DrawMenuExtras ENDP

UI_DrawMenuMain PROC EXPORT
	LOCAL pcbBuffer:DWORD 
	
	UI_MENU_MAIN_HEIGHT	EQU 16*UI_SCALE + UI_BTN_H*6 + UI_BTN_M*6 + UI_HR_H
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_MAIN_HEIGHT/2
	
	FontSize 8, 16
	invoke UI_Text, ADDR AppName, ScreenHalf.X, ebx, BP_ALIGN_CENTER, 0
	add ebx, 16*UI_SCALE + UI_HR_H
	
	;invoke UI_HR, UIXFrom, ebx
	;add ebx, UI_HR_H
	
	FontSize 4, 8
	.IF !(HasSave)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Button, StrMenuContinue, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIFade, UI_FADE_OUT
		mov UIFadeCallback, OFFSET uiMenuContinue
		mov UIFadeVal, 0
		mov deltaScale, 0
		mov UIState, UI_STATE_FADING
	.ENDIF
	.IF (HasSave)
		invoke UI_ShowTextPopupHint, StrLayerNumber, FALSE
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuNewGame, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (HasSave)
			mov UIPopupMenu, UIPP_OVERWRITE
		.ELSE
			mov UIFade, UI_FADE_OUT
			mov UIFadeCallback, OFFSET GameStartNew
			mov UIFadeVal, 0
			mov deltaScale, 0
			mov UIState, UI_STATE_FADING
		.ENDIF
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuMultiplayer, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov pcbBuffer, SIZEOF NetPlayer.Username
		invoke GetUserNameA, ADDR NetPlayers[0].Username, ADDR pcbBuffer
		
		invoke GetPrivateProfileString, ADDR SettingsIniMisc, \
		ADDR SettingsIniUsername, ADDR NetPlayers[0].Username, \
		ADDR NetPlayers[0].Username, SIZEOF NetPlayer.Username, \
		ADDR SettingsIniPathAbs
		
		invoke GetPrivateProfileString, ADDR SettingsIniMisc, \
		ADDR SettingsIniIP, ADDR NetServerAddr, ADDR NetServerAddr, \
		SIZEOF NetServerAddr, ADDR SettingsIniPathAbs
		
		invoke GetPrivateProfileString, ADDR SettingsIniMisc, \
		ADDR SettingsIniPort, ADDR NetPortStr, ADDR NetPortStr, \
		SIZEOF NetPortStr, ADDR SettingsIniPathAbs
		
		mov UIState, UI_STATE_MENU_MULTIPLAYER
		
		.IF !(GameTips & GAME_TIP_MULTIPLAYER)
			mov UIPopupMenu, UIPP_MULTIPLAYER
			or GameTips, GAME_TIP_MULTIPLAYER
			invoke Settings_SaveEnum, ADDR SettingsRegGameTips, ADDR GameTips, 1
		.ENDIF
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuExtras, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIState, UI_STATE_MENU_EXTRAS
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuSettings, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIState, UI_STATE_MENU_SETTINGS
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuQuit, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIFade, UI_FADE_OUT
		mov UIFadeCallback, OFFSET uiMenuExit
		mov UIFadeVal, 0
		mov deltaScale, 0
		mov UIState, UI_STATE_FADING
		call UI_HandleMenuEscape
	.ENDIF
	
	push bpFontWidth
	push bpFontHeight
	FontSize 3, 6
	mov eax, UIScreenScaled.X
	add eax, 4
	mov pcbBuffer, eax
	IFDEF MODE_DEBUG
	
	mov ebx, UIScreenScaled.W
	sub ebx, 20*UI_SCALE+4
	invoke UI_Text, s("DEBUG BUILD"), pcbBuffer, ebx, 0, 0
	add ebx, 7*UI_SCALE
	invoke UI_Text, ADDR AsmTime, pcbBuffer, ebx, 0, 0
	ENDIF
	
	mov ebx, UIScreenScaled.W
	sub ebx, 6*UI_SCALE+4
	invoke UI_Text, ADDR AppVersion, pcbBuffer, ebx, 0, 0
	pop bpFontHeight
	pop bpFontWidth
	
	ret
	uiMenuContinue:
		invoke alSourceStop, SndMus[20]
		call GameInit
		call Settings_LoadGame
		call GameStart
		mov UIFade, UI_FADE_IN
		mov UIFadeVal, FLT_1
		mov GameState, GAME_STATE_GAME
		retn
	uiMenuExit:
		invoke bpDestroyForm, ADDR FMain
		mov UIFadeCallback, 0
		retn
UI_DrawMenuMain ENDP

UI_DrawMenuMultiplayer PROC EXPORT
	UI_MENU_MULTIPLAYER_HEIGHT	EQU UI_EDIT_H*3 + UI_BTN_H*4 + UI_BTN_M*3 + \
	UI_HR_H*2
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_MULTIPLAYER_HEIGHT/2
	
	invoke UI_Edit, ADDR NetPlayers[0].Username, ScreenHalf.X, ebx, \
	SIZEOF NetPlayers.Username, FALSE, StrMenuUsername
	add ebx, UI_EDIT_H + UI_BTN_M
	
	mov UISmallButtons, TRUE
	pushb UIButtonType
	mov UIButtonType, UI_CLICKER
	mov edx, ScreenHalf.X
	sub edx, UI_BTN_WS + UI_BTN_M/2
	invoke UI_Button, 0, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		mov al, NetPlayers[0].Skin
		and al, 1111b
		inc al
		.IF (al > 7)
			xor al, al
		.ENDIF
		and NetPlayers[0].Skin, 11110000b
		or NetPlayers[0].Skin, al
	.ENDIF
	call glPushMatrix	; Draw player color
	mov edx, ScreenHalf.X
	sub edx, (UI_BTN_WS + UI_BTN_M/2) - (UI_BTN_WS-UI_BTN_H)/2
	invoke glTranslatei, edx, ebx, 0
	invoke glScalef, f(%UI_BTN_H), f(%UI_BTN_H), FLT_1
	invoke glBindTexture, GL_TEXTURE_2D, TexPlrHead
	invoke glEnable, GL_ALPHA_TEST
	invoke Net_SetColorBySkin, NetPlayers[0].Skin, FLT_1
	invoke glCallList, ScreenQuad
	invoke glColor3fv, ADDR clWhite
	invoke glDisable, GL_ALPHA_TEST
	call glPopMatrix
	
	mov edx, ScreenHalf.X
	add edx, UI_BTN_M/2
	invoke UI_Button, 0, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		mov al, NetPlayers[0].Skin
		shr al, 4
		inc al
		.IF (al > NET_PLAYER_FACES-1)
			xor al, al
		.ENDIF
		shl al, 4
		and NetPlayers[0].Skin, 1111b
		or NetPlayers[0].Skin, al
	.ENDIF
	call glPushMatrix	; Draw player eyes
	mov edx, ScreenHalf.X
	add edx, UI_BTN_M/2 + (UI_BTN_WS-UI_TXT_H*2)/2
	mov eax, ebx
	add eax, (UI_BTN_H-UI_TXT_H)/2
	invoke glTranslatei, edx, eax, 0
	invoke glScalef, f(%(UI_TXT_H*2)), f(%UI_TXT_H), FLT_1
	movzx pax, NetPlayers[0].Skin
	and pax, 11110000b
	;shr pax, 4
	;mov pcx, 12
	;mul pcx
	add pax, OFFSET TexPlrFace1
	mov ecx, bpMouseClient[0]
	mov edx, ScreenHalf.X
	add edx, UI_BTN_WS
	.IF (SDWORD PTR ecx < ScreenHalf.X)
		add pax, 8
	.ELSEIF (SDWORD PTR ecx > edx)
		add pax, 4
	.ENDIF
	invoke glBindTexture, GL_TEXTURE_2D, DWORD PTR [pax]
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	invoke glCallList, ScreenQuad
	invoke glDisable, GL_BLEND
	call glPopMatrix
	popb UIButtonType
	mov UISmallButtons, FALSE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Edit, ADDR NetServerAddr, ScreenHalf.X, ebx, \
	SIZEOF NetServerAddr, TRUE, StrMenuIP
	add ebx, UI_EDIT_H + UI_BTN_M
	
	invoke UI_Edit, ADDR NetPortStr, ScreenHalf.X, ebx, \
	SIZEOF NetPortStr, TRUE, StrMenuPort
	add ebx, UI_EDIT_H + UI_BTN_M
	
	invoke UI_Button, StrMenuHost, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF !(rv(StrBlank, ADDR NetPlayers[0].Username))
			invoke Settings_Save, OFFSET SettingsIniMisc
			invoke CreateThread, NULL, 0, OFFSET Net_Host, 0, 0, NULL
		.ENDIF
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuConnect, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF !(rv(StrBlank, ADDR NetPlayers[0].Username))
			invoke Settings_Save, OFFSET SettingsIniMisc
			invoke CreateThread, NULL, 0, OFFSET Net_Connect, 0, 0, NULL
		.ENDIF
	.ENDIF
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuBack, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	ret
UI_DrawMenuMultiplayer ENDP

UI_DrawMenuPause PROC EXPORT
	UI_MENU_PAUSE_HEIGHT	EQU UI_BTN_H*5 + UI_BTN_M*4
	UI_MENU_PAUSE_HEIGHTM	EQU UI_BTN_H*4 + UI_BTN_M*3
	
	mov ebx, ScreenHalf.Y
	.IF (NetSock)
		sub ebx, UI_MENU_PAUSE_HEIGHTM/2
	.ELSE
		sub ebx, UI_MENU_PAUSE_HEIGHT/2
	
		invoke UI_Text, StrMenuPaused, ScreenHalf.X, ebx, BP_ALIGN_CENTER, 0
		add ebx, UI_BTN_H + UI_BTN_M
	.ENDIF
	
	invoke UI_Button, StrMenuResume, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuExtras, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIState, UI_STATE_MENU_EXTRAS
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuSettings, ScreenHalf.X, ebx, BP_ALIGN_CENTER
	.IF (al)
		mov UIState, UI_STATE_MENU_SETTINGS
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	.IF (GameState != GAME_STATE_LOBBY)
		bpMEM32 UITextPopupY, f(%UI_BTN_M)
		bpMPM UITextPopupStr, StrLayerNumber
		mov UITextPopupSmall, FALSE
	.ENDIF
	
	.IF (NetSock)
		invoke UI_Button, StrMenuDisconnect, ScreenHalf.X, ebx, BP_ALIGN_CENTER
		.IF (al)
			call Net_Close
		.ENDIF
	.ELSE
		invoke UI_Button, StrMenuQuit, ScreenHalf.X, ebx, BP_ALIGN_CENTER
		.IF (al)
			mov UIPopupMenu, UIPP_EXIT
		.ENDIF
	.ENDIF
	ret
UI_DrawMenuPause ENDP

UI_DrawMenuSettings PROC EXPORT
	LOCAL fFind:WIN32_FIND_DATAA, hFind:BPPtr, langStr[32]:BYTE, hFile:BPPtr
	LOCAL dwBytesRead:DWORD	; Needed for older WinAPI
	
	UI_MENU_SETTINGS_HEIGHT	EQU UI_BTN_H*8 + UI_BTN_M*6 + UI_HR_H
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_SETTINGS_HEIGHT/2
	
	invoke UI_Button, StrMenuGraphics, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu)
			mov UIComboboxMenu, 0
		.ENDIF
		mov UIState, UI_STATE_MENU_SETTINGS_GRAPHICS
		mov SettingsChanged, FALSE
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Button, StrMenuControls, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu)
			mov UIComboboxMenu, 0
		.ENDIF
		mov UIState, UI_STATE_MENU_SETTINGS_CONTROLS
		mov SettingsChanged, FALSE
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke Vector2Set, ADDR UISliderRange, f(0), f(2)
	invoke UI_Slider, StrMenuVolume, UIXFrom, ebx, OFFSET SettingsAudioVolume
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsAudioVolume
		invoke Settings_Save, OFFSET SettingsIniAudio
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke Vector2Set, ADDR UISliderRange, f(0), f(1)
	invoke UI_Slider, StrMenuMusic, UIXFrom, ebx, OFFSET SettingsAudioMusic
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsAudioMusic
		invoke Settings_Save, OFFSET SettingsIniAudio
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke Vector2Set, ADDR UISliderRange, f(0), f(1)
	invoke UI_Slider, StrMenuSounds, UIXFrom, ebx, OFFSET SettingsAudioSounds
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsAudioSounds
		invoke Settings_Save, OFFSET SettingsIniAudio
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Combobox, StrMenuLanguage, UIXFrom, ebx, UICB_LANGUAGE
	.IF (pax)
		invoke FindFirstFile, OFFSET SettingsLangPath, ADDR fFind
		mov hFind, pax
		
		uiLanguageEnum:
		.IF !(fFind.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)
			invoke RtlZeroMemory, ADDR langStr, 32
			
			invoke bpArrayAppend, UILangs, ADDR fFind.cFileName, 32
			mov UILangs, pax
			
			; Insert dir path before filename
			invoke RtlMoveMemory, ADDR fFind.cFileName + LANGOFFSET,
			ADDR fFind.cFileName, MAX_PATH - LANGOFFSET
			invoke RtlMoveMemory, ADDR fFind.cFileName,
			OFFSET SettingsLangPath, LANGOFFSET
			
			print ADDR fFind.cFileName, 9
			
			invoke CreateFile, ADDR fFind.cFileName, GENERIC_READ, \
			FILE_SHARE_READ, 0, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, 0
			mov hFile, pax
			
			invoke ReadFile, hFile, ADDR langStr, 32, ADDR dwBytesRead, 0
			invoke CloseHandle, hFile
			
			; Replace newline char with 0 to terminate string
			xor pax, pax
			.WHILE (pax < 32)
				.IF (langStr[pax] == 13) || (langStr[pax] == 10)
					mov langStr[pax], 0
					.BREAK
				.ENDIF
				inc pax
			.ENDW
			
			print ADDR langStr, 13, 10
			
			invoke UI_ComboboxAdd, ADDR langStr
		.ENDIF
		invoke FindNextFile, hFind, ADDR fFind
		cmp pax, 0
		jne uiLanguageEnum
		
		invoke FindClose, hFind
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Checkbox, StrMenuCameraBobbing, UIXFrom, ebx, \
	OFFSET SettingsMiscCameraBobbing
	invoke UI_ShowTextPopupHint, StrMenuHintCameraBobbing, TRUE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuBack, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	ret
UI_DrawMenuSettings ENDP

UI_DrawMenuSettingsControls PROC EXPORT
	UI_MENU_CONTROLS_HEIGHT	EQU UI_BTN_H*8 + UI_BTN_M*5 + UI_HR_H*3
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_CONTROLS_HEIGHT/2
	
	; Mouse section
	invoke Vector2Set, ADDR UISliderRange, f(0.05), f(2.5)
	invoke UI_Slider, StrMenuMouseSens, UIXFrom, ebx, \
	OFFSET SettingsControlsMouseSensitivity
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsControlsMouseSensitivity
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	.IF !(bpRawInput)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Checkbox, StrMenuMouseRaw, UIXFrom, ebx, \
	OFFSET SettingsControlsRawMouse
	invoke UI_ShowTextPopupHint, StrMenuHintRawMouse, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Checkbox, StrMenuMouseSmoothing, UIXFrom, ebx, \
	OFFSET SettingsControlsMouseSmoothing
	invoke UI_ShowTextPopupHint, StrMenuHintMouseSmoothing, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Checkbox, StrMenuInvertY, UIXFrom, ebx, \
	OFFSET SettingsControlsInvertY
	invoke UI_ShowTextPopupHint, StrMenuHintInvertY, TRUE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	; Joystick section
	invoke UI_Checkbox, StrMenuUseGpad, UIXFrom, ebx, \
	OFFSET SettingsControlsJoystick
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke Vector2Set, ADDR UISliderRange, f(0.5), f(8.0)
	invoke UI_Slider, StrMenuGpadSpd, UIXFrom, ebx, \
	OFFSET SettingsControlsJoystickSpeed
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsControlsJoystickSpeed
	.ENDIF
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	; Bindings
	invoke UI_Button, StrMenuBindings, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu)
			mov UIComboboxMenu, 0
		.ENDIF
		mov UIState, UI_STATE_MENU_SETTINGS_CONTROLS_BINDINGS
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintBindings, TRUE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	mov UISmallButtons, TRUE
	mov edx, UIXFrom
	sub edx, UI_BTN_WS + UI_BTN_M/2
	invoke UI_Button, StrMenuCancel, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		.IF (UIComboboxMenu > 0)
			call UI_HandleMenuEscape
		.ENDIF
		call UI_HandleMenuEscape
	.ENDIF
	
	mov edx, UIXFrom
	add edx, UI_BTN_M/2
	invoke UI_Button, StrMenuOK, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		invoke Settings_Save, OFFSET SettingsIniControls
		.IF (UIComboboxMenu > 0)
			call UI_HandleMenuEscape
		.ENDIF
		call UI_HandleMenuEscape
	.ENDIF
	
	mov UISmallButtons, FALSE
	
	ret
UI_DrawMenuSettingsControls ENDP

UI_DrawMenuSettingsControlsBindings PROC EXPORT
	LOCAL leftPos:REAL4, rightPos:REAL4, height:SDWORD
	
	;   idfk there's a button being pulled from outta my ass and some bullshit
	; margins I just don't care don't make me align this any more
	UI_MENU_BINDINGS_WIDTH	EQU UI_BTN_WS*3 + UI_BTN_M*2
	UI_MENU_BINDINGS_HEIGHT	EQU UI_BTN_H*9 + UI_BTN_M*6 + UI_HR_H*2
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_BINDINGS_HEIGHT/2
	
	mov eax, ScreenHalf.X
	sub eax, UI_MENU_BINDINGS_WIDTH/2
	mov leftPos, eax
	add eax, UI_BTN_WS*2 + UI_BTN_M*2 + (UI_BTN_WS/2)
	mov rightPos, eax
	
	mov eax, ScreenHalf.X
	sub eax, UI_BTN_WS + UI_BTN_M
	invoke UI_Text, StrMenuAction, eax, ebx, BP_ALIGN_CENTER, 0
	invoke UI_Text, StrMenuKey, ScreenHalf.X, ebx, BP_ALIGN_CENTER, 0
	mov eax, ScreenHalf.X
	add eax, UI_BTN_WS + UI_BTN_M
	invoke UI_Text, StrMenuGamepad, eax, ebx, BP_ALIGN_CENTER, 0
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	mov eax, ScreenHalf.X
	add eax, UI_MENU_BINDINGS_WIDTH/2 + UI_BTN_M*3
	mov height, UI_MENU_BINDINGS_HEIGHT - UI_BTN_H*3 - UI_BTN_M*2 - UI_HR_H*2
	mov edx, ebx
	add edx, UI_BTN_M
	invoke UI_Scrollbar, eax, edx, height
	
	mov UISmallButtons, TRUE
	
	invoke glEnable, GL_STENCIL_TEST
	invoke glStencilFunc, GL_ALWAYS, 1, 0FFh
	invoke glStencilMask, 0FFh
	invoke glClear, GL_STENCIL_BUFFER_BIT
	
	call glPushMatrix	; Bounding box
	invoke glColorMask, GL_FALSE, GL_FALSE, GL_FALSE, GL_FALSE
	invoke glTranslatei, leftPos, ebx, 0
	
	invoke UI_DrawRectangle, UI_MENU_BINDINGS_WIDTH, height
	
	invoke glColorMask, GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE
	call glPopMatrix
	
	push pbx
	sub ebx, UIScroll
	
	invoke glStencilFunc, GL_EQUAL, 1, 0FFh
	invoke glStencilMask, 0
	
	; Up
	invoke UI_Text, StrMenuInUp, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBUp, \
	StrMenuInUp
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBUp, \
	StrMenuInUp
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Down
	invoke UI_Text, StrMenuInDown, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBDown, \
	StrMenuInDown
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBDown, \
	StrMenuInDown
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Left
	invoke UI_Text, StrMenuInLeft, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBLeft, \
	StrMenuInLeft
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBLeft, \
	StrMenuInLeft
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Right
	invoke UI_Text, StrMenuInRight, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBRight, \
	StrMenuInRight
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBRight, \
	StrMenuInRight
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Look up
	invoke UI_Text, StrMenuInLookUp, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBLookUp, \
	StrMenuInLookUp
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBLookUp, \
	StrMenuInLookUp
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Look down
	invoke UI_Text, StrMenuInLookDown, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBLookDown, \
	StrMenuInLookDown
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBLookDown, \
	StrMenuInLookDown
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Look left
	invoke UI_Text, StrMenuInLookLeft, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBLookLeft, \
	StrMenuInLookLeft
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBLookLeft, \
	StrMenuInLookLeft
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Look right
	invoke UI_Text, StrMenuInLookRight, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBLookRight, \
	StrMenuInLookRight
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBLookRight, \
	StrMenuInLookRight
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Crouch
	invoke UI_Text, StrMenuInCrouch, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBCrouch, \
	StrMenuInCrouch
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBCrouch, \
	StrMenuInCrouch
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Glyph
	invoke UI_Text, StrMenuInGlyph, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBGlyph, \
	StrMenuInGlyph
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBGlyph, \
	StrMenuInGlyph
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Action
	invoke UI_Text, StrMenuInAction, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBAction, \
	StrMenuInAction
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBAction, \
	StrMenuInAction
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Confirm
	invoke UI_Text, StrMenuInConfirm, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBConfirm, \
	StrMenuInConfirm
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBConfirm, \
	StrMenuInConfirm
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Powerup
	invoke UI_Text, StrMenuInPowerup, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBPowerup, \
	StrMenuInPowerup
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBPowerup, \
	StrMenuInPowerup
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Players
	invoke UI_Text, StrMenuInPlayers, leftPos, ebx, BP_ALIGN_LEFT, 0
	invoke UI_KeyMapper, BIND_KEY_MOUSE, ScreenHalf.X, ebx,	ADDR IBPlayers, \
	StrMenuInPlayers
	invoke UI_KeyMapper, BIND_JOYSTICK, rightPos, ebx,		ADDR JBPlayers, \
	StrMenuInPlayers
	add ebx, UI_BTN_H
	
	invoke glDisable, GL_STENCIL_TEST
	
	add ebx, UIScroll
	sub ebx, (UI_BTN_H*2 + UI_HR_H*2) + (UI_BTN_H*6 + UI_BTN_M*4)
	add ebx, UI_MENU_BINDINGS_HEIGHT/2
	sub ebx, ScreenHalf.Y
	mov UIScrollLimit, ebx
	
	pop pbx
	add ebx, UI_MENU_BINDINGS_HEIGHT - UI_BTN_H*3 - UI_BTN_M*2 - UI_HR_H*2
	
	
	mov UISmallButtons, FALSE
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuBack, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	ret
UI_DrawMenuSettingsControlsBindings ENDP

UI_DrawMenuSettingsGraphics PROC EXPORT
	LOCAL dm:DEVMODEAFIX, res:Vector2, resEnum:DWORD, strPtr:BPPtr
	LOCAL nameStr[32]:BYTE, devNamePtr:BPPtr
	
	UI_MENU_GRAPHICS_HEIGHT	EQU UI_BTN_H*9 + UI_BTN_M*6 + UI_HR_H*2
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_GRAPHICS_HEIGHT/2
	
	.IF (SettingsGraphicsWindowMode == BP_WINDOW_MODE_FULLSCREEN)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Combobox, StrMenuResolution, UIXFrom, ebx, UICB_RESOLUTION
	.IF (al)
		mov UIScroll, 0
		
		mov dm.dmSize, SIZEOF DEVMODEAFIX
		mov dm.dmDriverExtra, 0
		invoke Vector2Set, ADDR res, 0, 0
		
		mov UIResSize, 0
		mov resEnum, 0			; to enumerate through all
		
		uiGraphicsResEnum:
		mov pax, FMain.DisplayDevice
		mov pcx, SIZEOF BPDisplayDevice
		mul pcx
		lea pax, bpDisplayDevices[pax].RawName
		mov devNamePtr, pax
		invoke EnumDisplaySettingsA, devNamePtr, resEnum, ADDR dm
		.IF (pax)
			invoke Vector2Set, ADDR res, dm.dmPelsWidth, dm.dmPelsHeight
			
			invoke RtlZeroMemory, ADDR nameStr, 32
			invoke IntToStr, ADDR nameStr, dm.dmPelsWidth, FALSE
			mov nameStr[pax], 'x'
			invoke IntToStr, ADDR nameStr[pax+1], dm.dmPelsHeight, TRUE
			
			.IF (rv(UI_ComboboxHas, ADDR nameStr))
				inc resEnum
				jmp uiGraphicsResEnum
			.ENDIF
			
			invoke bpArrayAppend, UIResolutions, ADDR res, SIZEOF Vector2
			mov UIResolutions, pax
			
			invoke UI_ComboboxAdd, ADDR nameStr
			
			mov ecx, SettingsGraphicsResolution[0]
			mov edx, SettingsGraphicsResolution[4]
			
			.IF (ecx == res.X) && (edx == res.Y)
				mov eax, UIComboboxCount
				or al, 128
				mov UIComboboxSelected, al
			.ENDIF
			
			add UIResSize, SIZEOF Vector2
			
			; loop
			inc resEnum
			jmp uiGraphicsResEnum
		.ENDIF
		call UI_ComboboxJumpToSelected
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Combobox, StrMenuDisplayMode, UIXFrom, ebx, UICB_DISPLAYMODE
	.IF (al)
		invoke UI_ComboboxAdd, StrMenuWindowed
		invoke UI_ComboboxAdd, StrMenuFullscreen
		invoke UI_ComboboxAdd, StrMenuExclusive
		.IF (SettingsGraphicsWindowMode == BP_WINDOW_MODE_WINDOWED)
			mov UIComboboxSelected, 129
		.ELSEIF (SettingsGraphicsWindowMode == BP_WINDOW_MODE_FULLSCREEN)
			mov UIComboboxSelected, 130
		.ELSEIF (SettingsGraphicsWindowMode == BP_WINDOW_MODE_FULLSCREEN_EX)
			mov UIComboboxSelected, 131
		.ENDIF
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintDisplayMode, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Combobox, StrMenuDisplayDev, UIXFrom, ebx, UICB_DISPLAYDEV
	.IF (al)	
		push pbx
		xor pbx, pbx
		.WHILE (pbx < bpDisplayDeviceCount)
			invoke RtlZeroMemory, ADDR nameStr, 32
			invoke IntToStr, ADDR nameStr, pbx, FALSE
			mov nameStr[1], ':'
			mov nameStr[2], ' '
			mov nameStr[3], '('
			
			
			mov pax, pbx
			mov pcx, SIZEOF BPDisplayDevice
			mul pcx
			push pbx
			mov pbx, pax
			invoke IntToStr, ADDR nameStr[4], \
			bpDisplayDevices[pbx].ScreenSize.x, FALSE
			mov nameStr[pax+4], 'x'
			push pax
			invoke IntToStr, ADDR nameStr[pax+5], \
			bpDisplayDevices[pbx].ScreenSize.y, FALSE
			pop pcx
			add pax, pcx
			mov nameStr[pax+5], ')'
			
			.IF (rv(UI_ComboboxHas, ADDR nameStr)) || \
			!(bpDisplayDevices[pbx].Active)
				pop pbx
				inc pbx
				.CONTINUE
			.ENDIF
			
			mov eax, UIComboboxCount
			.IF (SettingsGraphicsDisplay == eax)
				or al, 128
				inc al
				mov UIComboboxSelected, al
			.ENDIF
			
			invoke bpArrayAppend, UIDisplays, ADDR UIComboboxCount, 4
			mov UIDisplays, pax
			invoke UI_ComboboxAdd, ADDR nameStr
			
			pop pbx
			inc pbx
		.ENDW
		pop pbx
		mov al, bpDisplayDevices[3*SIZEOF BPDisplayDevice].Active
		print ubyte$(al), 13, 10
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintDisplayDev, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_Checkbox, StrMenuVSync, UIXFrom, ebx, OFFSET SettingsGraphicsVSync
	invoke UI_ShowTextPopupHint, StrMenuHintVSync, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke Vector2Set, ADDR UISliderRange, f(0.5), f(4)
	mov UISliderDispVal, OFFSET SettingsGraphicsUIScale
	invoke UI_Slider, StrMenuUIScale, UIXFrom, ebx, OFFSET UIScaleReal
	mov ah, UIID
	.IF (al)
		bpMEM32 SettingsGraphicsUIScale, UIScaleReal
		xor pcx, pcx
		.WHILE (pcx < SIZEOF UIScaleSnap)
			mov res.X, rv(flDistance, UIScaleReal, UIScaleSnap[pcx])
			fcmp res.X, f(0.05)
			.IF (Carry?)
				bpMEM32 SettingsGraphicsUIScale, UIScaleSnap[pcx]
				.BREAK
			.ENDIF
			add pcx, 4
		.ENDW
		
		mov ah, UIID
		invoke Settings_SetOption, OFFSET SettingsGraphicsUIScale
	.ELSEIF (UIPressedPrev == ah)
		bpMEM32 UIScaleForMouse, SettingsGraphicsUIScale
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke Vector2Set, ADDR UISliderRange, f(3), f(10)
	mov UISliderZeros, FALSE
	fild SettingsGraphicsMazeCull
	fstp resEnum
	invoke UI_Slider, StrMenuMazeCull, UIXFrom, ebx, ADDR resEnum
	.IF (al)
		fld resEnum
		fistp SettingsGraphicsMazeCull
		mov SettingsChanged, TRUE
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintMazeCull, TRUE
	mov UISliderZeros, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Effects
	invoke UI_Button, StrMenuEffects, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu)
			mov UIComboboxMenu, 0
		.ENDIF
		mov UIState, UI_STATE_MENU_SETTINGS_GRAPHICS_EFFECTS
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Gamma
	invoke UI_Button, StrMenuGammaSetup, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (UIComboboxMenu)
			mov UIComboboxMenu, 0
		.ENDIF
		mov UIState, UI_STATE_MENU_SETTINGS_GRAPHICS_GAMMA
	.ENDIF
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	mov UISmallButtons, TRUE
	mov edx, UIXFrom
	sub edx, UI_BTN_WS + UI_BTN_M/2
	invoke UI_Button, StrMenuCancel, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		.IF (UIComboboxMenu > 0)
			call UI_HandleMenuEscape
		.ENDIF
		call UI_HandleMenuEscape
	.ENDIF
	
	mov edx, UIXFrom
	add edx, UI_BTN_M/2
	invoke UI_Button, StrMenuOK, edx, ebx, BP_ALIGN_LEFT
	.IF (al)
		invoke Settings_Save, OFFSET SettingsIniGraphics
		.IF (UIComboboxMenu > 0)
			call UI_HandleMenuEscape
		.ENDIF
		call UI_HandleMenuEscape
	.ENDIF
	
	mov UISmallButtons, FALSE
	ret
UI_DrawMenuSettingsGraphics ENDP

UI_DrawMenuSettingsGraphicsEffects PROC EXPORT
	LOCAL pxFmts[256]:DWORD, numFmts:DWORD, samples:DWORD, wglsamples:DWORD
	LOCAL nameStr[32]:BYTE

	UI_MENU_EFFECTS_HEIGHT	EQU UI_BTN_H*7 + UI_BTN_M*5 + UI_HR_H
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_EFFECTS_HEIGHT/2
	
	; MSAA
	.IF !(wglChoosePixelFormatARB)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Combobox, StrMenuMSAA, UIXFrom, ebx, UICB_MSAA
	.IF (al)		
		.IF (wglChoosePixelFormatARB)
			vinvoke wglChoosePixelFormatARB, FMain.DeviceContext, \
			ADDR ARBPixelAttribs, 0, 256, ADDR pxFmts, ADDR numFmts
			
			print str$(numFmts), 13, 10
			
			mov wglsamples, 2042h
			push pbx
			xor pbx, pbx
			.WHILE (pbx < numFmts)
				
				mov pcx, pbx
				shl pcx, 2
				vinvoke wglGetPixelFormatAttribivARB, FMain.DeviceContext, \
				pxFmts[pcx], 0, 1, ADDR wglsamples, ADDR samples
				
				invoke RtlZeroMemory, ADDR nameStr, 32
				.IF (!samples)
					invoke RtlMoveMemory, ADDR nameStr, StrMenuOff, 32
				.ELSE
					invoke IntToStr, ADDR nameStr, samples, FALSE
					lea pcx, nameStr
					add pax, pcx
					mov BYTE PTR [pax], 120	; 'x'
				.ENDIF
				invoke UI_ComboboxHas, ADDR nameStr
				.IF (!al)
					mov UIMSAA, rv(bpArrayAppend, UIMSAA, ADDR samples, 4)
					invoke UI_ComboboxAdd, ADDR nameStr
					print str$(samples), 9
					print str$(SettingsGraphicsMSAA), 13, 10
					mov eax, SettingsGraphicsMSAA
					.IF (eax == samples)
						mov eax, UIComboboxCount
						or al, 128
						mov UIComboboxSelected, al
					.ENDIF
				.ENDIF
				inc pbx
			.ENDW
			pop pbx
		.ENDIF
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintMSAA, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Pixelization
	.IF (FXReadPixelsTest == FX_RP_BROKEN)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Combobox, StrMenuPixelization, UIXFrom, ebx, UICB_PIXELIZATION
	.IF (al)
		invoke UI_ComboboxAdd, StrMenuOff
		invoke UI_ComboboxAdd, StrMenuNormal
		invoke UI_ComboboxAdd, StrMenuExtreme
		.IF (SettingsGraphicsPixelization == 0)
			mov UIComboboxSelected, 129
		.ELSEIF (SettingsGraphicsPixelization == 2)
			mov UIComboboxSelected, 130
		.ELSEIF (SettingsGraphicsPixelization == 3)
			mov UIComboboxSelected, 131
		.ENDIF
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintPixelization, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Posterization
	.IF (FXReadPixelsTest == FX_RP_BROKEN)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Combobox, StrMenuPosterization, UIXFrom, ebx, UICB_POSTERIZATION
	.IF (al)
		invoke UI_ComboboxAdd, StrMenuOff
		invoke UI_ComboboxAdd, StrMenuNormal
		invoke UI_ComboboxAdd, StrMenuExtreme
		mov eax, SettingsGraphicsPosterization
		add eax, 129
		add UIComboboxSelected, al
	.ENDIF
	invoke UI_ShowTextPopupHint, StrMenuHintPosterization, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Afterimage
	.IF (FXReadPixelsTest == FX_RP_BROKEN)
		mov UIDisabled, TRUE
	.ENDIF
	invoke UI_Checkbox, StrMenuAfterimage, UIXFrom, ebx, \
	OFFSET SettingsGraphicsAfterimage
	invoke UI_ShowTextPopupHint, StrMenuHintAfterimage, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Particles
	invoke UI_Checkbox, StrMenuParticles, UIXFrom, ebx, \
	OFFSET SettingsGraphicsParticles
	invoke UI_ShowTextPopupHint, StrMenuHintParticles, TRUE
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Animation interpolation
	invoke UI_Checkbox, StrMenuInterpolation, UIXFrom, ebx, \
	OFFSET SettingsGraphicsInterpolation
	invoke UI_ShowTextPopupHint, StrMenuHintInterpolation, TRUE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuBack, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		call UI_HandleMenuEscape
	.ENDIF
	ret
UI_DrawMenuSettingsGraphicsEffects ENDP

UI_DrawMenuSettingsGraphicsGamma PROC EXPORT
	UI_MENU_GAMMA_WIDTH		EQU 128*UI_SCALE
	UI_MENU_GAMMA_HEIGHT	EQU 64*UI_SCALE + UI_BTN_H*4 + UI_BTN_M*2 + UI_HR_H
	
	mov ebx, ScreenHalf.Y
	sub ebx, UI_MENU_GAMMA_HEIGHT/2
	
	call glPushMatrix
	mov eax, ScreenHalf.X
	sub eax, UI_MENU_GAMMA_WIDTH/2
	invoke glTranslatei, eax, ebx, 0
	invoke glScalef, f(%(128*UI_SCALE)), f(%(64*UI_SCALE)), f(1)
	invoke glBindTexture, GL_TEXTURE_2D, TexGamma
	invoke glCallList, ScreenQuad
	invoke FX_DrawGamma, SettingsGraphicsGamma
	call glPopMatrix
	add ebx, 64*UI_SCALE
	
	push bpFontWidth
	push bpFontHeight
	FontSize 3, 6
	invoke UI_Text, StrMenuGammaDesc, ScreenHalf.X, ebx, BP_ALIGN_CENTER, 0
	pop bpFontHeight
	pop bpFontWidth
	add ebx, UI_BTN_H + UI_BTN_M
	
	.IF (SettingsGraphicsGammaBypass)
		mov UIDisabled, TRUE
	.ENDIF
	invoke Vector2Set, ADDR UISliderRange, f(0.1), f(1)
	invoke UI_Slider, StrMenuGamma, UIXFrom, ebx, OFFSET SettingsGraphicsGamma
	.IF (al)
		invoke Settings_SetOption, OFFSET SettingsGraphicsGamma
	.ENDIF
	add ebx, UI_BTN_H + UI_BTN_M
	
	; Bypass
	invoke UI_Checkbox, StrMenuBypass, UIXFrom, ebx, \
	OFFSET SettingsGraphicsGammaBypass
	invoke UI_ShowTextPopupHint, StrMenuHintGammaBypass, TRUE
	add ebx, UI_BTN_H
	
	invoke UI_HR, UIXFrom, ebx
	add ebx, UI_HR_H
	
	invoke UI_Button, StrMenuOK, UIXFrom, ebx, BP_ALIGN_CENTER
	.IF (al)
		.IF (GameTips & GAME_TIP_GAMMA_DISC)
			call UI_HandleMenuEscape
		.ELSE
			invoke Settings_Save, OFFSET SettingsIniGraphics
			mov UIState, UI_STATE_MENU_MAIN
			or GameTips, GAME_TIP_GAMMA_DISC
			invoke Settings_SaveEnum, ADDR SettingsRegGameTips, ADDR GameTips, 1
		.ENDIF
	.ENDIF
	ret
UI_DrawMenuSettingsGraphicsGamma ENDP

UI_DrawPopupMenu PROC EXPORT
	invoke UI_DrawFullscreen, f(0.75)	; Another background darkening frame
	.IF (UIFocus < 128)
		mov UIFocus, 128
	.ENDIF
	
	invoke glColor4fv, ADDR clWhite
	invoke glBindTexture, GL_TEXTURE_2D, 0
	
	SWITCH UIPopupMenu
		CASE UIPP_EXIT
			mov UIComboboxCount, 2
			
			UIPP_EXIT_H		EQU UI_TXT_H*3+UI_TXT_M + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_EXIT_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuReallyQuit, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H*3+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			mov UISmallButtons, TRUE
			mov edx, ScreenHalf.X
			sub edx, UI_BTN_WS + UI_BTN_M/2
			invoke UI_Button, StrMenuNo, edx, ebx, BP_ALIGN_LEFT
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
			mov edx, ScreenHalf.X
			add edx, UI_BTN_M/2
			invoke UI_Button, StrMenuYes, edx, ebx, BP_ALIGN_LEFT
			.IF (al)
				mov UIFade, UI_FADE_OUT
				mov UIFadeCallback, OFFSET MenuInit
				mov UIFadeVal, 0
				mov deltaScale, 0
				mov UIState, UI_STATE_FADING
				call UI_HandleMenuEscape
			.ENDIF
			mov UISmallButtons, FALSE
		CASE UIPP_DISCARD
			mov UIComboboxCount, 3
			
			UIPP_CANCEL_W	EQU UI_BTN_WS*3 + UI_BTN_M*2
			UIPP_CANCEL_H	EQU UI_BTN_H*2 + UI_HR_H
		
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_CANCEL_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuDiscardSett, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_BTN_H
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			mov UISmallButtons, TRUE
			mov edx, ScreenHalf.X
			sub edx, UI_BTN_WS + UI_BTN_M
			invoke UI_Button, StrMenuCancel, edx, ebx, BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
			invoke UI_Button, StrMenuDiscard, ScreenHalf.X, ebx, BP_ALIGN_CENTER
			.IF (al)
				push pbx
				.IF (UIState == UI_STATE_MENU_SETTINGS_CONTROLS)
					push OFFSET SettingsIniControls
				.ELSEIF (UIState == UI_STATE_MENU_SETTINGS_GRAPHICS)
					push OFFSET SettingsIniGraphics
				.ENDIF
				call Settings_Load
				call UI_HandleMenuEscape
				call UI_HandleMenuEscape
				pop pbx
			.ENDIF
			
			mov edx, ScreenHalf.X
			add edx, UI_BTN_WS + UI_BTN_M
			invoke UI_Button, StrMenuSave, edx, ebx, BP_ALIGN_CENTER
			.IF (al)
				.IF (UIState == UI_STATE_MENU_SETTINGS_GRAPHICS)
					lea pax, SettingsIniGraphics
				.ELSEIF (UIState == UI_STATE_MENU_SETTINGS_CONTROLS)
					lea pax, SettingsIniControls
				.ENDIF
				invoke Settings_Save, pax
				call UI_HandleMenuEscape
				call UI_HandleMenuEscape
			.ENDIF
			mov UISmallButtons, FALSE
			
		CASE UIPP_RESTART
			mov UIComboboxCount, 1
			
			UIPP_RESTART_H		EQU UI_TXT_H*2+UI_TXT_M + UI_BTN_H + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_RESTART_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuRestartSett, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H*2+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			invoke UI_Button, StrMenuOK, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
		CASE UIPP_BIND
			mov UIComboboxCount, 1
			
			UIPP_BIND_H		EQU UI_BTN_H*2 + UI_BRD_M*2 + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_BIND_H/2
			add ebx, UI_BRD_M
			
			push bpFontWidth
			push bpFontHeight
			FontSize 3, 6
			invoke UI_Text, StrMenuRebinding, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_BTN_H/2
			invoke UI_Text, UIBindStr, ScreenHalf.X, ebx, BP_ALIGN_CENTER, 0
			pop bpFontHeight
			pop bpFontWidth
			add ebx, UI_BTN_H/2
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			invoke UI_Button, StrMenuCancel, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
	
		CASE UIPP_OVERWRITE
			mov UIComboboxCount, 2
			
			UIPP_OVERWRITE_H	EQU UI_TXT_H*3+UI_TXT_M + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_OVERWRITE_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuOverwrite, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H*3+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			mov UISmallButtons, TRUE
			mov edx, ScreenHalf.X
			sub edx, UI_BTN_WS + UI_BTN_M/2
			invoke UI_Button, StrMenuNo, edx, ebx, BP_ALIGN_LEFT
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
			mov edx, ScreenHalf.X
			add edx, UI_BTN_M/2
			invoke UI_Button, StrMenuYes, edx, ebx, BP_ALIGN_LEFT
			.IF (al)
				mov UIFade, UI_FADE_OUT
				mov UIFadeCallback, OFFSET GameStartNew
				mov UIFadeVal, 0
				mov deltaScale, 0
				mov UIState, UI_STATE_FADING
				call UI_HandleMenuEscape
			.ENDIF
			mov UISmallButtons, FALSE
			
		CASE UIPP_CONNFAIL
			mov UIComboboxCount, 1
			
			UIPP_CONNFAIL_H		EQU UI_TXT_H*2+UI_TXT_M + UI_BTN_H + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_CONNFAIL_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuConnFail, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H*2+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			invoke UI_Button, StrMenuOK, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
		CASE UIPP_SERVDISC
			mov UIComboboxCount, 1
			
			UIPP_SERVDISC_H		EQU UI_TXT_H*2+UI_TXT_M + UI_BTN_H + UI_HR_H
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_SERVDISC_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuServDisc, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H*2+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			invoke UI_Button, StrMenuOK, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
		CASE UIPP_MULTIPLAYER
			mov UIComboboxCount, 1
			
			UIPP_MULTIPLAYER_H	EQU UI_TXT_H*4+UI_TXT_M + UI_BTN_H + UI_HR_H*2
			
			mov ebx, ScreenHalf.Y
			sub ebx, UIPP_MULTIPLAYER_H/2
			add ebx, UI_BRD_M
			
			invoke UI_Text, StrMenuDisclaimer, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			add ebx, UI_TXT_H
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			push bpFontWidth
			push bpFontHeight
			FontSize 3, 6
			invoke UI_Text, StrMenuDiscMult, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, 0
			pop bpFontHeight
			pop bpFontWidth
			add ebx, UI_TXT_H*3+UI_TXT_M
			
			invoke UI_HR, ScreenHalf.X, ebx
			add ebx, UI_HR_H
			
			invoke UI_Button, StrMenuOK, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER
			.IF (al)
				call UI_HandleMenuEscape
			.ENDIF
			
	ENDSW
	ret
UI_DrawPopupMenu ENDP

UI_DrawPlayers PROC EXPORT
	LOCAL xLeft:DWORD, xFace:DWORD, xRight:DWORD, yFrom:DWORD
	
	invoke UI_DrawFullscreen, f(0.5)
	
	mov eax, ScreenHalf.X
	shr eax, 1	; /2
	mov xFace, eax
	add eax, UI_BTN_H
	mov xLeft, eax
	mov eax, ScreenHalf.X
	shr eax, 1	; /2
	add eax, ScreenHalf.X
	mov xRight, eax	
	print str$(NetPlayersCount), 13, 10
	
	mov eax, NetPlayersCount
	mov ecx, UI_BTN_H + UI_BTN_M
	mul ecx
	sub eax, UI_BTN_M
	add eax, UI_BTN_H + UI_HR_H
	shr eax, 1	; /2
	mov ebx, ScreenHalf.Y
	sub ebx, eax
	
	invoke UI_Text, StrMenuUsername, xFace, ebx, BP_ALIGN_LEFT, 0
	invoke UI_Text, StrMenuScore, xRight, ebx, BP_ALIGN_RIGHT, 0
	add ebx, UI_BTN_H
	
	invoke UI_HR, ScreenHalf.X, ebx
	add ebx, UI_HR_H
	
	mov yFrom, ebx
	xor pbx, pbx
	.WHILE (pbx < SIZEOF NetPlayers)
		.IF (NetPlayers[pbx].PlayerID != -1)
			invoke Net_SetColorBySkin, NetPlayers[pbx].Skin, FLT_1
			
			call glPushMatrix
			invoke glTranslatei, xFace, yFrom, 1
			invoke glScalei, UI_TXT_H, UI_TXT_H, 1
			invoke glEnable, GL_ALPHA_TEST
			invoke glBindTexture, GL_TEXTURE_2D, TexPlrHead
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_ALPHA_TEST
			call glPopMatrix
			
			;invoke Net_SetColorBySkin, 0, FLT_1
			invoke glColor4fv, ADDR clWhite
			
			invoke UI_Text, ADDR NetPlayers[pbx].Username, xLeft, yFrom, \
			BP_ALIGN_LEFT, 0
			invoke UI_Text, str$(NetPlayersV[pbx].Score), xRight, yFrom, \
			BP_ALIGN_RIGHT, 0
			
			add yFrom, UI_BTN_H + UI_BTN_M
		.ENDIF
		add pbx, SIZEOF NetPlayer
	.ENDW
	ret
UI_DrawPlayers ENDP

UI_DrawRectangle PROC EXPORT RectWidth:DWORD, RectHeight:DWORD
	call glPushMatrix
	invoke glScalei, RectWidth, RectHeight, 1
	invoke glCallList, ScreenQuad
	call glPopMatrix
	ret
	
	; Mesa sometimes doesn't like this here and is a fucking idiot
	invoke glBegin, GL_QUADS
		invoke glVertex2i, 0, 0
		invoke glVertex2i, 0, RectHeight
		invoke glVertex2i, RectWidth, RectHeight
		invoke glVertex2i, RectWidth, 0
	invoke glEnd
	ret
UI_DrawRectangle ENDP

UI_HandleMenuEscape PROC EXPORT
	mov UIPressed, 0
	.IF (UIPopupMenu)
		mov UIBinding, 0
		
		mov UIPopupMenu, 0
		mbm UIFocus, UIFocusBeforePopup
		ret
	.ENDIF
	.IF (UIComboboxMenu == -1)
		mov UIComboboxMenu, 0
	.ELSEIF (UIComboboxMenu)
		mov UIComboboxMenu, -1
		fld1
		fsub UIComboboxXLerp
		fstp UIComboboxXLerp
		mbm UIFocus, UIFocusBeforePopup
		ret
	.ENDIF
	.IF (PlrState >= PLAYER_STATE_INTRO_DARK) \
	&& (PlrState <= PLAYER_STATE_INTRO_TEXT3)
		.IF (MazeState == MAZE_STATE_END)
			call MenuInit
		.ELSE
			call GameStart
			mov UIFadeVal, FLT_1
		.ENDIF
	.ELSEIF (MazeNote & 16)
		mov MazeNote, 0
		.IF (UIState == UI_STATE_MENU_EXTRA_INSPECT)
			mov UIState, UI_STATE_MENU_EXTRAS
		.ELSE
			bpMEM32 deltaScale, f(1)
		.ENDIF
	.ELSEIF (UIState == UI_STATE_GAME) && !(MazeMotryaHedge)
		vinvoke PauseGame, TRUE
		invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_VISIBLE
		
		mov UIState, UI_STATE_MENU_PAUSE
	.ELSEIF (UIState == UI_STATE_MENU_EXTRA_INSPECT)
		mov UIPlush, 0
		mov UIState, UI_STATE_MENU_EXTRAS
	.ELSEIF (UIState >= UI_STATE_MENU_SETTINGS_CONTROLS_BINDINGS)
		mov UIState, UI_STATE_MENU_SETTINGS_CONTROLS
	.ELSEIF (UIState >= UI_STATE_MENU_SETTINGS_GRAPHICS_EFFECTS)
		mov UIState, UI_STATE_MENU_SETTINGS_GRAPHICS
	.ELSEIF (UIState >= UI_STATE_MENU_SETTINGS_GRAPHICS)
		.IF (SettingsChanged)
			mbm UIFocusBeforePopup, UIFocus
			mov UIPopupMenu, UIPP_DISCARD
		.ELSE
			mov UIState, UI_STATE_MENU_SETTINGS
		.ENDIF
	.ELSEIF (UIState >= UI_STATE_MENU_REALLY_EXIT)
		.IF (GameState == GAME_STATE_MENU)
			mov UIState, UI_STATE_MENU_MAIN		
		.ELSE
			mov UIState, UI_STATE_MENU_PAUSE
		.ENDIF
	.ELSEIF (UIState == UI_STATE_MENU_PAUSE)
		vinvoke PauseGame, FALSE
		invoke bpSetMouseMode, ADDR FMain, BP_MOUSE_MODE_LOCKED
		invoke Vector2Copy, ADDR bpMouseClientPrev, ADDR FMain.ScreenCnt
		invoke Vector2Copy, ADDR bpMouseScreenPrev, ADDR FMain.ScreenCnt
		
		mov UIState, UI_STATE_GAME
	.ELSEIF (UIState == UI_STATE_MENU_MAIN)
		.IF (UIMenuSplash < 2)
			.IF (GameTips & GAME_TIP_GAMMA_DISC)	; not first time running
				mov UIMenuSplashTimer, FLT_NEG
				mov UIFade, UI_FADE_OUT
				mov UIFadeVal, FLT_1
			.ENDIF
		.ENDIF
	.ENDIF
	ret
UI_HandleMenuEscape ENDP

UI_MouseFocus PROC EXPORT X:SDWORD, Y:SDWORD, W:DWORD, H:DWORD, ID:BYTE
	.IF !(UIPressed)
		.IF (UIPopupMenu) && (ID < 128)
			ret
		.ENDIF
		.IF (InputLook.X) || (InputLook.Y)
			mov eax, X
			add eax, W
			invoke intInRange, UIMouseScaled.X, X, eax
			mov cl, al
			mov eax, Y
			add eax, H
			invoke intInRange, UIMouseScaled.Y, Y, eax
			and al, cl
			mov cl, ID
			.IF (al)
				mov UIFocus, cl
			.ELSEIF (UIFocus == cl)
				mov UIFocus, 0
				mov UIPressed, 0
			.ENDIF
		.ENDIF
	.ENDIF
	ret
UI_MouseFocus ENDP

UI_PlaySubtitles PROC EXPORT SubPtr:BPPtr, Count:DWORD, StrPtrPtr:BPPtr
	bpMPM UISubPlayPtr, SubPtr
	bpMEM32 UISubPlayCount, Count
	bpMPM UISubPlayStrPtr, StrPtrPtr
	mov UISubPlayTimer, 0
	ret
UI_PlaySubtitles ENDP

UI_ShowSubtitles PROC EXPORT String:BPPtr, Duration:REAL4
	bpMPM UISubtitlesStr, String
	bpMEM32 UISubtitlesTimer, Duration
	.IF (UISubType)
		mov UISubTypeLen, 1
		bpMEM32 UISubTypeTimer, UISubTypeDur
	.ELSE
		mov UISubTypeLen, 0
	.ENDIF
	ret
UI_ShowSubtitles ENDP

UI_ShowTextPopup PROC EXPORT StrPtr:BPPtr, Duration:REAL4
	mov UITextPopupSmall, FALSE
	mov UITextPopup, UI_FADE_IN
	bpMEM32 UITextPopupTimer, Duration
	bpMEM32 UITextPopupY, f(%(-UI_BTN_H - UI_BTN_M))
	bpMPM UITextPopupStr, StrPtr
	ret
UI_ShowTextPopup ENDP

UI_ShowTextPopupHint PROC EXPORT StrPtr:BPPtr, PopupSmall:BPBool
	mov al, UIFocus
	.IF (al == UIID)
		mov UITextPopupSmall, FALSE
		mov UITextPopup, UI_FADE_IN
		bpMEM32 UITextPopupTimer, f(0.1)
		bpMPM UITextPopupStr, StrPtr
		.IF (UITextPopup == UI_FADE_NONE)
			bpMEM32 UITextPopupY, f(%(-UI_BTN_H - UI_BTN_M))
		.ENDIF
		mbm UITextPopupSmall, PopupSmall
	.ENDIF
	ret
UI_ShowTextPopupHint ENDP



UI_Create PROC EXPORT 
	FontSize 4, 8
	bpMEM32 UIScaleForMouse, SettingsGraphicsUIScale
	ret
UI_Create ENDP

UI_Draw PROC EXPORT
	LOCAL flVal:REAL4, flVal1:REAL4
	
	.IF (SettingsGraphicsMSAA)
		invoke glDisable, GL_MULTISAMPLE
	.ENDIF
	invoke glDepthMask, GL_FALSE
	invoke glDisable, GL_DEPTH_TEST
	invoke glDisable, GL_LIGHTING
	invoke glDisable, GL_FOG
	
	; Render downscaled overlay
	invoke glMatrixMode, GL_PROJECTION
	call glLoadIdentity
	.IF (FXRenderSize.X)
		invoke gluOrtho2Di, 0, FXRenderSize.X, FXRenderSize.Y, 0
	.ENDIF
	
	invoke glMatrixMode, GL_MODELVIEW
	call glLoadIdentity
	
	; Full-screen effects
	.IF !(Loading)
		invoke glScalei, FXRenderSize.X, FXRenderSize.Y, 1
		
		; Flash
		.IF (PlrPowerup == MAZE_POWERUP_CAMERA) && (PlrPowerupVal) && \
		!(DrawWireframe)
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
			invoke glBindTexture, GL_TEXTURE_2D, TexFlash
			invoke glColor4f, FLT_1, FLT_1, FLT_1, PlrPowerupVal
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_BLEND
		.ENDIF
		
		; Freeze
		.IF (FreezeTime)
			invoke glEnable, GL_COLOR_LOGIC_OP
			invoke glLogicOp, GL_EQUIV
			invoke glBindTexture, GL_TEXTURE_2D, 0
			
			fld1
			fsub PlrPowerupDur
			fmul st, st
			fmul st, st
			fld st
			fmul f(100)
			fsin
			fmul
			fmul f(0.01)
			fadd f(0.64)
			fstp flVal
			
			invoke glColor3f, flVal, flVal, flVal
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_COLOR_LOGIC_OP
		.ENDIF
			
		; Kubale inkblot
		.IF (KubaleVision)
			call glPushMatrix
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_ZERO, GL_ONE_MINUS_SRC_COLOR
			invoke glColor3f, KubaleVision, KubaleVision, KubaleVision
			mov pax, KubaleInkblot
			invoke glBindTexture, GL_TEXTURE_2D, TexKubaleV[pax]
			invoke glScalef, f(0.5), f(1), f(1)
			invoke glCallList, ScreenQuad
			invoke glScalef, f(-1), f(1), f(1)
			invoke glTranslatef, f(-2), 0, 0
			invoke glCullFace, GL_FRONT
			invoke glCallList, ScreenQuad
			invoke glCullFace, GL_BACK
			invoke glDisable, GL_BLEND
			invoke glColor3fv, OFFSET clWhite
			call glPopMatrix
		.ENDIF
		
		; Gamma
		.IF !(SettingsGraphicsGammaBypass)
			invoke FX_DrawGamma, SettingsGraphicsGamma
		.ENDIF
			
		; White save fade
		.IF (UIWhiteFadeVal)
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_ONE, GL_ONE
			invoke glBindTexture, GL_TEXTURE_2D, 0
			invoke glColor3f, UIWhiteFadeVal, UIWhiteFadeVal, UIWhiteFadeVal
			invoke glCallList, ScreenQuad
			invoke glColor3fv, OFFSET clWhite
			invoke glDisable, GL_BLEND
		.ENDIF
		; Noise
		.IF (SettingsGraphicsNoise)
			invoke glBindTexture, GL_TEXTURE_2D, TexNoise
			invoke FX_DrawNoise, f(0.3)
			.IF (MazeState == MAZE_STATE_ASCEND) || \
			(MazeState == MAZE_STATE_WASTELAND)
				invoke FX_DrawNoise, MazeAscendNoise
				invoke FX_DrawNoise, MazeAscendNoise
			.ENDIF
		.ENDIF		
		; Vignette
		.IF (SettingsGraphicsVignette)
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_DST_COLOR, GL_ZERO
			invoke glBindTexture, GL_TEXTURE_2D, TexVignette
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_BLEND
		.ENDIF
		
		; Red vignette
		.IF (SettingsGraphicsVignette) && (PlrHealth != FLT_1)
			invoke glEnable, GL_ALPHA_TEST
			invoke glEnable, GL_BLEND
			invoke glAlphaFunc, GL_GREATER, PlrHealth
			invoke glBlendFunc, GL_ZERO, GL_ONE_MINUS_SRC_COLOR
			fld1
			fsub PlrHealth
			sub psp, SIZEOF BPPtr*3
			fstp REAL4 PTR [psp]
			mov eax, REAL4 PTR [psp]
			mov REAL4 PTR [psp+SIZEOF BPPtr], eax
			mov REAL4 PTR [psp+(SIZEOF BPPtr*2)], eax
			call glColor3f
			invoke glBindTexture, GL_TEXTURE_2D, TexVignetteRed
			invoke glCallList, ScreenQuad
			invoke glAlphaFunc, GL_GREATER, f(0.5)
			invoke glColor3fv, OFFSET clWhite
			invoke glDisable, GL_ALPHA_TEST
			invoke glDisable, GL_BLEND
		.ENDIF
			
		; Fade
		.IF (UIFadeDisp)
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
			invoke glBindTexture, GL_TEXTURE_2D, 0
			invoke glColor4f, 0, 0, 0, UIFadeDisp
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_BLEND
		.ENDIF
		
		
		; Motrya
		.IF (MazeMotrya == MAZE_MOTRYA_UI)
			call glPushMatrix
			invoke glMatrixMode, GL_PROJECTION
			call glPushMatrix
			call glLoadIdentity
			invoke gluPerspectivef, CamFOV, FMain.Aspect, f(0.01), f(1000)
			invoke glMatrixMode, GL_MODELVIEW
			call glLoadIdentity
			
			invoke glEnable, GL_DEPTH_TEST
			invoke glDepthMask, GL_TRUE
			invoke glEnable, GL_LIGHTING
			invoke glEnable, GL_FOG
			invoke glClear, GL_DEPTH_BUFFER_BIT
			
			invoke glTranslatef, f(-1), f(-1.2), f(-3)
			invoke glColor4fv, ADDR clWhite
			call Maze_DrawMotrya
			invoke glDepthMask, GL_FALSE
			invoke glDisable, GL_DEPTH_TEST
			invoke glDisable, GL_LIGHTING
			invoke glDisable, GL_FOG
			
			
			invoke glMatrixMode, GL_PROJECTION
			call glPopMatrix
			invoke glMatrixMode, GL_MODELVIEW
			call glPopMatrix
		.ENDIF
			
		.IF (SettingsGraphicsAfterimage)
			call FX_PushAfterimage
		.ENDIF
	.ENDIF
	
	
	; Rain
	.IF !(SettingsGraphicsParticles)
		.IF (PlrState == PLAYER_STATE_INTRO_CITY) \
		|| (PlrState == PLAYER_STATE_INTRO_OUTSKIRTS) \
		|| (PlrState == PLAYER_STATE_INTRO_WOODS)
			invoke glBindTexture, GL_TEXTURE_2D, TexRain
			invoke FX_DrawNoise, f(0.1)
		.ENDIF
	.ENDIF
	
	; Wmblyk jumpscare
	.IF (Wmblyk == WMBLYK_JUMPSCARE)
		invoke glBindTexture, GL_TEXTURE_2D, TexWmblykJumpscare
		invoke glEnable, GL_BLEND
		invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
		invoke glColor4f, f(1), f(1), f(1), WmblykStateVal
		invoke glCallList, ScreenQuad
		invoke glDisable, GL_BLEND
		invoke glColor4fv, OFFSET clWhite
	.ENDIF
	
	
	; Initialize full-scale projection
	invoke glMatrixMode, GL_PROJECTION
	call glLoadIdentity
	.IF (ScreenSizeF.X)
		invoke gluOrtho2Df, 0, ScreenSizeF.X, ScreenSizeF.Y, 0
	.ENDIF
	
	invoke glMatrixMode, GL_MODELVIEW
	call glLoadIdentity
	invoke glScalef, ScreenSizeF.X, ScreenSizeF.Y, f(1)
	
	.IF ((FXReadPixelsTest != FX_RP_BROKEN) && (PlrPowerup == MAZE_POWERUP_CAMERA) \
	&& (PlrPowerupVal) && (DrawWireframe))
		invoke FX_ScreenTexture, ADDR TexFlash
	.ENDIF
	.IF (SettingsGraphicsAfterimage) || (SettingsGraphicsPixelization) || \
	(SettingsGraphicsPosterization)
		invoke FX_ScreenTexture, FXAfterimage
		.IF (SettingsGraphicsPixelization)
			invoke glViewport, 0, 0, FMain.ScreenSize.x, FMain.ScreenSize.y
		.ENDIF
	.ENDIF
	.IF !(Loading)
		invoke glColor4fv, OFFSET clWhite
		.IF (SettingsGraphicsAfterimage)
			call FX_DrawAfterimage
		.ELSEIF (SettingsGraphicsPixelization)||(SettingsGraphicsPosterization)
			mov pax, FXAfterimage
			invoke glBindTexture, GL_TEXTURE_2D, DWORD PTR [pax]
			invoke glCallList, ScreenQuad
		.ENDIF
	.ENDIF
	
	; UI Drawing
	call glLoadIdentity
	
	.IF (SettingsGraphicsUIScale != FLT_1)
		invoke glTranslatef, UIScreenCntAcc.X, UIScreenCntAcc.Y, 0
		invoke glScalef, SettingsGraphicsUIScale, SettingsGraphicsUIScale, f(1)
	.ENDIF
	
	; Powerup display
	.IF (PlrPowerup) && (PlrState == PLAYER_STATE_GAME) && \
	(GameState == GAME_STATE_GAME)
		call glPushMatrix
		
		invoke glTranslate2fv, ADDR PlrPowerupPos
		
		fld FMain.Aspect
		fmul f(%UI_POWERUP)
		fstp flVal
		
		call glPushMatrix
		invoke glScalef, flVal, flVal, f(1)
		invoke glEnable, GL_BLEND
		invoke glColor3fv, ADDR clGray
		invoke glBlendFunc, GL_ONE, GL_ONE
		invoke glBindTexture, GL_TEXTURE_2D, TexLight
		invoke glCallList, ScreenQuad
		invoke glColor3fv, ADDR clWhite
		invoke glDisable, GL_BLEND
		call glPopMatrix
		
		
		call glPushMatrix
		invoke glFrontFace, GL_CW
		invoke glDepthMask, GL_TRUE
		invoke glEnable, GL_DEPTH_TEST
		
		push 0
		sub psp, SIZEOF BPPtr*2
		fld PlrPowerupRot
		fsin
		fmul f(8)
		fadd flVal
		fstp REAL4 PTR [psp+SIZEOF BPPtr]
		fld flVal
		fmul f(0.5)
		fstp REAL4 PTR [psp]
		call glTranslatef
		
		invoke glScalef, flVal, flVal, f(1)
		
		invoke glRotatef, f(180), 0, 0, f(1)
		invoke glRotatefr, PlrPowerupRot, 0, f(1), 0
		
		invoke glBindTexture, GL_TEXTURE_2D, TexPowerups
		movzx pax, PlrPowerup
		dec pax
		shl pax, 2
		invoke glCallList, MdlPowerups[pax]
		
		invoke glFrontFace, GL_CCW
		invoke glDepthMask, GL_FALSE
		invoke glDisable, GL_DEPTH_TEST
		call glPopMatrix
		
		invoke glTranslatef, 0, flVal, 0
		invoke UI_TextInput, s("_ "), IBPowerup, JBPowerup, 0, \
		-UI_TXT_H-UI_TXT_M, BP_ALIGN_LEFT, BP_ALIGN_LEFT
		
		invoke glBindTexture, GL_TEXTURE_2D, 0
		invoke glColor3fv, ADDR clBlack
		;invoke glTranslatef, 0, flVal, 0
		invoke glScalef, flVal, f(%UI_SLD_H), f(1)
		invoke glCallList, ScreenQuad
		invoke glColor3fv, ADDR clWhite
		invoke glScalef, PlrPowerupDur, f(1), f(1)
		invoke glCallList, ScreenQuad	
		
		call glPopMatrix
	.ENDIF
	
	; Plushie
	.IF (UIPlush)
		.IF (UIState == UI_STATE_MENU_EXTRA_INSPECT)
			invoke UI_DrawFullscreen, f(0.5)
		.ENDIF
		
		call glPushMatrix
		invoke glMatrixMode, GL_PROJECTION
		call glPushMatrix
		call glLoadIdentity
		invoke gluPerspectivef, f(100), FMain.Aspect, f(0.01), f(100)
		invoke glMatrixMode, GL_MODELVIEW
		call glLoadIdentity
		
		invoke glPushAttrib, GL_ENABLE_BIT or GL_LIGHTING_BIT
		Vector3Push CamLightPos
		invoke Vector3Copy, ADDR CamLightPos, ADDR Vector3Zero
		invoke glLightfv, GL_LIGHT0, GL_POSITION, ADDR CamLightPos
		Vector3Pop CamLightPos
		
		invoke glEnable, GL_ALPHA_TEST
		invoke glEnable, GL_LIGHTING
		invoke glEnable, GL_DEPTH_TEST
		invoke glDepthMask, GL_TRUE
		invoke glClear, GL_DEPTH_BUFFER_BIT
		
		invoke glColorMask, GL_FALSE, GL_FALSE, GL_FALSE, GL_FALSE
		
		invoke glTranslate3fv, ADDR UIPlushPos
		invoke glRotate2fv, ADDR UIPlushRot
		;invoke glRotatef, UIPlushPos.Z, 0, 0, FLT_1
		fld1
		fadd UIPlushSqueak
		fstp flVal
		fld1
		fsub UIPlushSqueak
		fstp flVal1
		
		invoke glScalef, flVal, flVal1, FLT_1
		push pbx
		movzx pbx, UIPlush
		dec pbx
		shl pbx, 2
		invoke glBindTexture, GL_TEXTURE_2D, TexPl[pbx]
		invoke glCallList, MdlPl[pbx]
		invoke glEnable, GL_BLEND
		invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
		invoke glMaterialfv, GL_FRONT, GL_AMBIENT_AND_DIFFUSE, ADDR UIPlushColor
		invoke glDepthMask, GL_FALSE
		invoke glDepthFunc, GL_EQUAL
		invoke glDisable, GL_ALPHA_TEST
		invoke glColorMask, GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE
		invoke glCallList, MdlPl[pbx]
		pop pbx
		
		invoke glDepthFunc, GL_LEQUAL
		
		invoke glDepthMask, GL_FALSE
		invoke glPopAttrib
		
		
		invoke glMatrixMode, GL_PROJECTION
		call glPopMatrix
		invoke glMatrixMode, GL_MODELVIEW
		call glPopMatrix
	.ENDIF
		
	FontSize 4, 8
	
	.IF (Loading)
		invoke glColor4fv, OFFSET clWhite
		
		SWITCH LoadState
			CASE LOADING_ANIMATIONS
				mov pax, StrLoadAnimations
			CASE LOADING_FONTS
				mov pax, StrLoadFonts
			CASE LOADING_MODELS
				mov pax, StrLoadModels
			CASE LOADING_TEXTURES
				mov pax, StrLoadTextures
			CASE LOADING_SOUNDS
				mov pax, StrLoadSounds
			CASE LOADING_FINISHED
				mov pax, StrLoadFinished
			DEFAULT
				mov pax, StrLoading
		ENDSW
		
		invoke UI_Text, pax, ScreenHalf.X, ScreenHalf.Y, BP_ALIGN_CENTER, \
		BP_ALIGN_CENTER
		
		jmp uiFinish
	.ENDIF
	
	; Splash screens
	.IF (UIState == UI_STATE_MENU_MAIN) && (UIMenuSplash < 2)
		invoke glClear, GL_COLOR_BUFFER_BIT
		.IF (UIMenuSplash == 0)
			invoke glBindTexture, GL_TEXTURE_2D, TexLogo[0]
			mov ecx, FMain.ScreenSize.y
			sub ecx, 142
			shr ecx, 1
			push 142
		.ELSE
			invoke glBindTexture, GL_TEXTURE_2D, TexLogo[4]
			mov ecx, FMain.ScreenSize.y
			sub ecx, 114
			shr ecx, 1
			push 114
		.ENDIF
		mov eax, FMain.ScreenSize.x
		sub eax, 512
		shr eax, 1
		invoke glTranslatei, eax, ecx, 0
		pop pax
		invoke glScalei, 512, eax, 1
		invoke glCallList, ScreenQuad
		
		jmp uiFinish
	.ENDIF
	
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	
	; Menu background darkening frame
	.IF (UIState != UI_STATE_GAME) && \
	((UIState != UI_STATE_MENU_SETTINGS_GRAPHICS_GAMMA) || \
	(GameState == GAME_STATE_MENU)) && \
	(UIState != UI_STATE_MENU_EXTRA_INSPECT) 
		invoke UI_DrawFullscreen, f(0.5)
	.ENDIF
	
	invoke glColor4fv, OFFSET clWhite
	
	; Texts
	
	; Note
	.IF (MazeNote & 16)
		invoke UI_DrawFullscreen, f(0.5)
		invoke glColor4fv, OFFSET clWhite
		
		call glPushMatrix
		mov eax, ScreenHalf.X
		sub eax, UI_NOTE/2
		mov ecx, ScreenHalf.Y
		sub ecx, UI_NOTE/2
		push pcx
		invoke glTranslatei, eax, ecx, 0
		invoke glScalef, f(%UI_NOTE), f(%UI_NOTE), f(1)
		invoke glEnable, GL_ALPHA_TEST
		.IF (MazeNote & 32)
			invoke glBindTexture, GL_TEXTURE_2D, TexPaperVebra
		.ELSE
			invoke glBindTexture, GL_TEXTURE_2D, TexPaper
		.ENDIF
		invoke glCallList, ScreenQuad
		invoke glDisable, GL_ALPHA_TEST
		
		movzx pax, MazeNote
		.IF (pax & 32)
			and pax, 1111b
			;dec pax
			invoke glBindTexture, GL_TEXTURE_2D, TexDraw[pax*4]
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
			invoke glScalef, f(0.33333333), f(0.33333333), f(1)
			invoke glTranslatef, f(1), f(2), 0
			invoke glCallList, ScreenQuad
			invoke glDisable, GL_BLEND
		.ENDIF
		call glPopMatrix
		
		invoke glColor3fv, OFFSET clBlack
		movzx pax, MazeNote
		and pax, not 16
		.IF (pax & 32)
			inc pax
			mov pcx, OFFSET StrNoteVebra1
			and pax, not 32
			;inc pax
		.ELSE
			mov pcx, OFFSET StrNote1
		.ENDIF
		dec pax
		shl pax, BPPtrShift
		add pax, pcx
		pop pcx
		mov edx, ScreenHalf.X
		sub edx, UI_NOTE/3 - 4*UI_SCALE
		.IF (MazeNote & 32)
			add ecx, UI_BTN_M
			add edx, UI_BTN_M
		.ELSE
			add ecx, UI_BTN_H
		.ENDIF
		invoke UI_Text, BPPtr PTR [pax], edx, ecx, 0, 0
		invoke glColor3fv, OFFSET clWhite
		
		.IF (UIState != UI_STATE_MENU_EXTRA_INSPECT)
			mov UIShadow, TRUE
			.IF (SettingsGraphicsUIScale != FLT_1)
				call glPushMatrix
				invoke glTranslatei, UIScreenScaled.X, UIScreenScaled.Y, 0
			.ENDIF
			invoke UI_TextInput, StrCCClose, IBMenu, JBMenu, UI_BTN_M, \
			UI_BTN_M, 0, 0
			.IF (SettingsGraphicsUIScale != FLT_1)
				call glPopMatrix
			.ENDIF	
			mov UIShadow, FALSE
		.ENDIF
	.ENDIF
	
	.IF (InputPlayers) && (NetSock) && (PlrState != PLAYER_STATE_LEADERBOARD)
		call UI_DrawPlayers
	.ENDIF
	
	; Player state-based
	SWITCH PlrState
		CASE PLAYER_STATE_INTRO_TEXT1
			invoke UI_Text, StrIntroText1, ScreenHalf.X, ScreenHalf.Y, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
		CASE PLAYER_STATE_INTRO_TEXT2
			invoke UI_Text, StrIntroText2, ScreenHalf.X, ScreenHalf.Y, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
		CASE PLAYER_STATE_INTRO_TEXT3
			invoke UI_Text, OFFSET AppName, ScreenHalf.X, ScreenHalf.Y, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
		CASE PLAYER_STATE_DEAD
			mov ebx, ScreenHalf.Y
			sub ebx, UI_BTN_H + UI_BTN_M
			.IF (UIDeadTipStr == OFFSET StrTipL)
				mov pax, OFFSET StrDeadL
			.ELSE
				mov pax, StrYouDied
			.ENDIF
			invoke UI_Text, pax, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
			add ebx, UI_BTN_H + UI_BTN_M
			invoke UI_Text, StrLayerNumber, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
			add ebx, UI_BTN_H + UI_BTN_M
			.IF (UIDeadTipStr)
				invoke UI_Text, UIDeadTipStr, ScreenHalf.X, ebx, \
				BP_ALIGN_CENTER, BP_ALIGN_CENTER
			.ENDIF
		CASE PLAYER_STATE_COMPLETED
			.IF (GameComplete)
				invoke glBindTexture, GL_TEXTURE_2D, UILoadTex
				call glPushMatrix
				
				mov eax, UIScreenScaled.W
				sub eax, UI_LOAD_S+UI_LOAD_S/4
				mov ecx, UIScreenScaled.X
				add ecx, UI_LOAD_S/4
				invoke glTranslatei, ecx, eax, 0
				
				invoke glScalef, f(%UI_LOAD_S), f(%UI_LOAD_S), f(%UI_LOAD_S)
				
				print real4$(UILoadTimer), 13, 10
				
				fld UILoadTimer
				frndint
				fmul f(0.25)
				fst flVal
				fadd f(0.25)
				fstp flVal1
				
				invoke glBegin, GL_QUADS
					invoke glTexCoord2f, flVal, 0
					invoke glVertex2i, 0, 1
					invoke glTexCoord2f, flVal1, 0
					invoke glVertex2i, 1, 1
					invoke glTexCoord2f, flVal1, f(1)
					invoke glVertex2i, 1, 0
					invoke glTexCoord2f, flVal, f(1)
					invoke glVertex2i, 0, 0
				call glEnd
				
				call glPopMatrix
			.ENDIF
			
			mov ebx, ScreenHalf.Y
			sub ebx, (UI_BTN_H + UI_BTN_M)/2
			invoke UI_Text, StrLayerNumber, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
			add ebx, UI_BTN_H + UI_BTN_M
			invoke UI_Text, ADDR NetFinishStr, ScreenHalf.X, ebx, \
			BP_ALIGN_CENTER, BP_ALIGN_CENTER
			
		CASE PLAYER_STATE_LEADERBOARD
			call UI_DrawLeaderboard
	ENDSW
	
	mov UIShadow, TRUE
	; Subtitles
	.IF (UISubType)
		bpMEM32 bpTextLength, UISubTypeLen
	.ENDIF
	.IF (UISubtitlesStr)
		mov ecx, UIScreenScaled.W
		sub ecx, UI_BTN_H*2
		; Input hint subtitles
		SWITCH UISubtitlesStr
			CASE StrCCCheckpoint, StrCCElevator, StrCCEnding, StrCCSaveErase, \
			StrCCShop, StrCCPowerupReplace, StrCCAirlock, StrCCTram, \
			StrCCTramExit
				invoke UI_TextInput, UISubtitlesStr, IBConfirm, JBConfirm, \
				ScreenHalf.X, ecx, BP_ALIGN_CENTER, BP_ALIGN_CENTER
			CASE StrCCFightBack, StrNetCCSwitch
				invoke UI_TextInput, UISubtitlesStr, IBAction, JBAction, \
				ScreenHalf.X, ecx, BP_ALIGN_CENTER, BP_ALIGN_CENTER	
			CASE StrCCCrouch
				invoke UI_TextInput, UISubtitlesStr, IBCrouch, JBCrouch, \
				ScreenHalf.X, ecx, BP_ALIGN_CENTER, BP_ALIGN_CENTER	
			CASE StrCCPlaceGlyph
				invoke UI_TextInput, UISubtitlesStr, IBGlyph, JBGlyph, \
				ScreenHalf.X, ecx, BP_ALIGN_CENTER, BP_ALIGN_CENTER				
			DEFAULT
				invoke UI_Text, UISubtitlesStr, ScreenHalf.X, ecx, \
				BP_ALIGN_CENTER, BP_ALIGN_CENTER
		ENDSW
	.ENDIF
	.IF (UISubType)
		mov bpTextLength, 0
	.ENDIF
	
	; Text popup
	.IF ((UITextPopup) || (UIState == UI_STATE_MENU_PAUSE)) && !(MazeNote & 16)\
	&& (UITextPopupStr)
		call glPushMatrix
		.IF (SettingsGraphicsUIScale != FLT_1)
			invoke glTranslatei, UIScreenScaled.X, UIScreenScaled.Y, 0
		.ENDIF
		mov pax, UITextPopupStr
		.IF (UIState == UI_STATE_MENU_PAUSE) && (pax == StrLayerNumber)
			mov eax, f(%(UI_BTN_M))
		.ELSE
			mov eax, UITextPopupY
		.ENDIF
		invoke glTranslatef, f(%(UI_BTN_M)), eax, 0
		.IF (UITextPopupSmall)
			FontSize 3, 6 
		.ENDIF
		invoke UI_Text, UITextPopupStr, 0, 0, 0, 0
		.IF (UITextPopupSmall)
			FontSize 4, 8
		.ENDIF
		call glPopMatrix
	.ENDIF
	mov UIShadow, FALSE
	
	; Draw combobox menus
	.IF (UIComboboxMenu > 0)
		mov UIID, 128
		call glPushMatrix
		call UI_DrawComboboxMenu
		call glPopMatrix
	.ENDIF
	
	; Draw menus
	mov UIID, 0
	SWITCH UIState
		CASE UI_STATE_MENU_PAUSE
			call UI_DrawMenuPause
		CASE UI_STATE_MENU_MAIN
			call UI_DrawMenuMain
		CASE UI_STATE_MENU_MULTIPLAYER
			call UI_DrawMenuMultiplayer
		CASE UI_STATE_MENU_EXTRAS
			call UI_DrawMenuExtras
		CASE UI_STATE_MENU_EXTRA_INSPECT
			call UI_DrawMenuExtraInspect
		CASE UI_STATE_MENU_SETTINGS
			call UI_DrawMenuSettings
		CASE UI_STATE_MENU_SETTINGS_CONTROLS
			call UI_DrawMenuSettingsControls
		CASE UI_STATE_MENU_SETTINGS_CONTROLS_BINDINGS
			call UI_DrawMenuSettingsControlsBindings
		CASE UI_STATE_MENU_SETTINGS_GRAPHICS
			call UI_DrawMenuSettingsGraphics
		CASE UI_STATE_MENU_SETTINGS_GRAPHICS_EFFECTS
			call UI_DrawMenuSettingsGraphicsEffects
		CASE UI_STATE_MENU_SETTINGS_GRAPHICS_GAMMA
			call UI_DrawMenuSettingsGraphicsGamma
	ENDSW
	; Draw popup menus
	.IF (UIPopupMenu)
		mov UIID, 128
		call UI_DrawPopupMenu
	.ENDIF
		
	IFDEF MODE_DEBUG
	.IF (UIDebug)
		call UI_DrawDebug
	.ENDIF
	ENDIF
	
	uiFinish:
		; Explicit UI menu splash fucking bruhh
		.IF (UIState == UI_STATE_MENU_MAIN) && (UIMenuSplash < 3)
			; Fade
			.IF (UIFadeDisp)
				call glPushMatrix
				invoke glEnable, GL_BLEND
				invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
				invoke glBindTexture, GL_TEXTURE_2D, 0
				invoke glColor4f, 0, 0, 0, UIFadeDisp
				invoke glScalef, ScreenSizeF.X, ScreenSizeF.Y, f(1)
				invoke glCallList, ScreenQuad
				invoke glDisable, GL_BLEND
				call glPopMatrix
			.ENDIF
		.ENDIF
		
		mbm UIPressedPrev, UIPressedPrev[1]
		mbm UIPressedPrev[1], UIPressed
		
		invoke glEnable, GL_LIGHTING
		invoke glEnable, GL_DEPTH_TEST
		invoke glEnable, GL_FOG
		invoke glDepthMask, GL_TRUE
		.IF (SettingsGraphicsMSAA)
			invoke glEnable, GL_MULTISAMPLE
		.ENDIF
	ret
UI_Draw ENDP

UI_Process PROC EXPORT
	LOCAL flVal:REAL4
	; Scale mouse
	
	fild bpMouseClient[0]
	fisub ScreenHalf.X
	fdiv UIScaleForMouse
	fiadd ScreenHalf.X
	fistp UIMouseScaled.X
	fild bpMouseClient[4]
	fisub ScreenHalf.Y
	fdiv UIScaleForMouse
	fiadd ScreenHalf.Y
	fistp UIMouseScaled.Y	
	
	; Do fading
	.IF (UIFade == UI_FADE_IN)
		.IF (UIState == UI_STATE_FADING)
			mov eax, deltaUnscaled
		.ELSE
			mov eax, deltaTime
		.ENDIF
		mov UIFadeVal, rv(flMove, UIFadeVal, 0, eax)
		.IF (UIFadeVal == 0)
			mov UIFade, UI_FADE_NONE
			.IF (UIFadeCallback)
				call UIFadeCallback
			.ENDIF
		.ENDIF
	.ELSEIF (UIFade == UI_FADE_OUT)
		.IF (UIState == UI_STATE_FADING)
			.IF (GameState == GAME_STATE_MENU)
				fld deltaUnscaled
				fmul f(2)
				fstp flVal
				invoke SndFade, ADDR SndMus[20], 0, flVal
			.ENDIF
			mov eax, deltaUnscaled
		.ELSE
			mov eax, deltaTime
		.ENDIF
		mov UIFadeVal, rv(flMove, UIFadeVal, FLT_1, eax)
		.IF (UIFadeVal == FLT_1)
			mov UIFade, UI_FADE_NONE
			.IF (UIFadeCallback)
				call UIFadeCallback
			.ENDIF
		.ENDIF
	.ENDIF
	fld UIFadeBase
	fsub UIFadeVal
	fld PlrHealth
	fmul
	fsubr f(1)
	fstp UIFadeDisp
	
	.IF (UIWhiteFade == UI_FADE_IN)
		mov UIWhiteFadeVal, rv(flMove, UIWhiteFadeVal, 0, deltaTime)
		.IF (UIWhiteFadeVal == 0)
			mov UIWhiteFade, UI_FADE_NONE
		.ENDIF
	.ENDIF
	
	; Text popup (layer, hint, etc)
	.IF (UITextPopup)
		fld deltaUnscaled
		fmul f(10)
		fstp flVal
		.IF (UITextPopup == UI_FADE_IN)
			mov UITextPopupY, rv(flLerp, UITextPopupY, f(%UI_BTN_M), flVal)
		.ELSEIF (UITextPopup == UI_FADE_OUT)
			mov UITextPopupY, rv(flLerp, UITextPopupY, f(%(-UI_BTN_H*2-UI_BTN_M)), flVal)
		.ENDIF
		
		fld UITextPopupTimer
		fsub deltaUnscaled
		fstp UITextPopupTimer
		
		mov eax, UITextPopupTimer
		.IF (eax & FLT_NEG)
			.IF (UITextPopup == UI_FADE_OUT)
				mov UITextPopup, UI_FADE_NONE
			.ELSE
				inc UITextPopup
				bpMEM32 UITextPopupTimer, f(2)
			.ENDIF
		.ENDIF
	
		.IF (NetSock)
			fild NetScore
			sub psp, SIZEOF BPPtr
			fstp REAL4 PTR [psp]
			pop pax
			mov NetUIScoreL, rv(flLerp, NetUIScoreL, eax, delta10)
			fld NetUIScoreL
			fistp flVal
			invoke IntToStr, ADDR NetScoreStr, flVal, TRUE
		.ENDIF
	.ENDIF
	
	; Do menu stuff
	; Splashes
	.IF (UIState == UI_STATE_MENU_MAIN) && (UIMenuSplash < 2)
		.IF !(UIMenuSplashTimer)
			mov UIFade, UI_FADE_IN
			mov UIFadeCallback, 0
			mov UIFadeVal, FLT_1
			mov UIFadeDisp, FLT_1
			
			bpMEM32 UIMenuSplashTimer, f(2)
		.ELSEIF (UIMenuSplashTimer & FLT_NEG) && (UIFade == UI_FADE_NONE)
			mov UIFade, UI_FADE_OUT
			mov UIFadeCallback, OFFSET uiMenuLogoFade
		.ENDIF
		
		fld UIMenuSplashTimer
		fsub deltaUnscaled
		fstp UIMenuSplashTimer
	.ELSEIF (UIState != UI_STATE_GAME)
		.IF (UIFocusType == UI_BUTTON_SMALL)	; Small button func shit
			.IF (UIMove == 1)
				mov InputUIDown, TRUE
				mov UIMove, 2
			.ELSEIF (UIMove == -1)
				mov InputUIUp, TRUE
				mov UIMove, 2
			.ENDIF
		.ELSEIF (UIFocusType == UI_EDIT)
			mov UIMove, 0
		.ELSE
			mov UIMove, 0
		.ENDIF
		.IF (InputUIRight)
			.IF (UIFocusType == UI_COMBOBOX)
				mbm UIPressed, UIFocus
			.ELSEIF (UIFocusType == UI_BUTTON_SMALL)
				mov InputUIDown, TRUE
			.ELSEIF (UIFocusType == UI_EDIT)
				inc UIEditCurPos
			.ENDIF
		.ELSEIF (InputUILeft)
			.IF (UIComboboxMenu > 0)
				call UI_HandleMenuEscape
			.ELSEIF (UIFocusType == UI_BUTTON_SMALL)
				mov InputUIUp, TRUE
			.ELSEIF (UIFocusType == UI_EDIT)
				dec UIEditCurPos
			.ENDIF
		.ENDIF
		.IF (InputUIUp)
			mov UIButtonJump, TRUE
			.IF (UIFocus == 129)
				mov pax, UIComboboxCount
				add al, 128
				mov UIFocus, al
			.ELSEIF (UIFocus <= 1)
				mov pax, UIState
				mov al, UIID
				mov UIFocus, al
			.ELSE
				dec UIFocus
				.IF !(UIMove) && !(InputUILeft) \
				&& (UIFocusType == UI_BUTTON_SMALL)
					mov UIMove, -1
				.ENDIF
			.ENDIF
		.ELSEIF (InputUIDown)
			mov UIButtonJump, TRUE
			.IF (UIFocus & 128)
				mov pax, UIComboboxCount
				add al, 128
			.ELSE
				mov pax, UIState
				mov al, UIID
				;mov al, UIElements[pax]
			.ENDIF
			.IF (UIFocus >= al)
				.IF (UIFocus & 128)
					mov UIFocus, 129
				.ELSE
					mov UIFocus, 1
				.ENDIF
			.ELSE
				inc UIFocus
				.IF !(UIMove) && !(InputUIRight) \
				&& (UIFocusType == UI_BUTTON_SMALL)
					mov UIMove, 1
				.ENDIF
			.ENDIF
		.ENDIF
		
		.IF (UIFocusType != UI_SLIDER) ;&& (UIFocusType != UI_EDIT)
			mov InputUILeft, FALSE
			mov InputUIRight, FALSE
		.ENDIF
		mov UIFocusType, UI_NONE
		
		.IF (UIMove == 2)
			mov UIMove, 0
		.ENDIF
		
		fild ScreenHalf.X
		.IF (UIComboboxMenu == -1)
			fcmp UIComboboxXLerp, f(0.99)
			.IF (!Carry?)
				mov UIComboboxMenu, 0
				bpMEM32 UIComboboxXLerp, f(1)
			.ENDIF
			
			fld1
			fsub UIComboboxXLerp
			push (UI_BTN_W+UI_BRD_M*2)/2
			fimul DWORD PTR [psp]
			pop pax
			fsub
		.ELSEIF (UIComboboxMenu)
			fld UIComboboxXLerp
			push (UI_BTN_W+UI_BRD_M*2)/2
			fimul DWORD PTR [psp]
			pop pax
			fsub
		.ENDIF
		fistp UIXFrom
		
		.IF (UIComboboxMenu)
			fld deltaUnscaled
			fmul f(12)
			fstp flVal
			mov UIComboboxXLerp, rv(flLerp, UIComboboxXLerp, f(1), flVal)
		.ENDIF
	.ENDIF
	
	.IF (UISubtitlesStr)
		.IF (UISubType)
			fld UISubTypeTimer
			fsub deltaTime
			fstp UISubTypeTimer
			
			.IF (UISubTypeTimer & FLT_NEG)
				fld UISubTypeTimer
				fadd UISubTypeDur
				fstp UISubTypeTimer
				
				inc UISubTypeLen
			.ENDIF
		.ENDIF
		
		fld UISubtitlesTimer
		fsub deltaTime
		fstp UISubtitlesTimer
		
		mov eax, UISubtitlesTimer
		.IF (eax & FLT_NEG)
			mov UISubtitlesStr, 0
			mov UISubtitlesTimer, 0
		.ENDIF
	.ENDIF
	
	.IF (UISubPlayCount)
		fld UISubPlayTimer
		fadd deltaTime
		fstp UISubPlayTimer
		
		mov pcx, UISubPlayPtr
		fcmp REAL4 PTR [pcx], UISubPlayTimer
		.IF (Carry?)
			mov pax, UISubPlayStrPtr
			.IF (UISubPlayMode == UI_CC_START_DURATION)
				mov ecx, REAL4 PTR [pcx+4]
			.ELSEIF (UISubPlayMode == UI_CC_START_END)
				fld REAL4 PTR [pcx+4]
				fsub REAL4 PTR [pcx]
				fstp flVal
				mov ecx, flVal
			.ENDIF
			invoke UI_ShowSubtitles, BPPtr PTR [pax], ecx
			
			.IF (UISubPlaySnd)
				invoke alSourcePlay, UISubPlaySnd
			.ENDIF
		
			dec UISubPlayCount
			add UISubPlayPtr, 8	; REAL4*2
			add UISubPlayStrPtr, SIZEOF BPPtr
		.ENDIF
	.ENDIF
	
	.IF (PlrState == PLAYER_STATE_COMPLETED)
		fcmp UILoadTimer, f(4)
		.IF (!Carry?)
			fld UILoadTimer
			fsub f(4)
			fstp UILoadTimer
		.ENDIF
		fld deltaTime
		fmul f(3)
		fadd UILoadTimer
		fstp UILoadTimer
	.ENDIF
	
	.IF (UIPlush)
		.IF (UIState == UI_STATE_MENU_EXTRA_INSPECT)
			fld deltaUnscaled
		.ELSE
			fld deltaTime
		.ENDIF
		fmul f(10)
		fstp flVal
		invoke DampedSpring, ADDR UIPlushSqueak[4], UIPlushSqueak[0], 0, \
		f(2.0), f(0.9), flVal
		fld UIPlushSqueak[4]
		fmul flVal
		fadd UIPlushSqueak
		fstp UIPlushSqueak
		
		.IF (UIState != UI_STATE_MENU_EXTRA_INSPECT)
			fld UIPlushRot.Y
			fabs
			fmul f(0.04)
			fmul deltaTime
			fadd deltaTime
			fstp flVal
			mov UIPlushRot.Y, rv(flLerp, UIPlushRot.Y, f(20), flVal)
			mov UIPlushPos.Z, rv(flLerp, UIPlushPos.Z, f(-0.4), flVal)
			
			fcmp UIPlushRot.Y, f(15)
			.IF (!Carry?) && !(UIPlushSqueaked)
				mov UIPlushSqueaked, TRUE
				bpMEM32 UIPlushSqueak[4], f(0.5)
				invoke alSourcef, SndSqueak, AL_PITCH, FLT_1
				invoke alSourcePlay, SndSqueak
			.ENDIF
			
			fcmp UIPlushRot.Y, f(17.9)
			.IF (!Carry?)
				fld f(19.9)
				fsub UIPlushRot.Y
				fmul f(0.5)
				fstp UIPlushColor.W
			.ENDIF
			
			fcmp UIPlushRot.Y, f(19.9)
			.IF (!Carry?)
				mov UIPlush, 0
			.ENDIF
		.ENDIF
	.ENDIF
	
	.IF (PlrPowerup)		
		fild UIScreenScaled.W
		fld FMain.Aspect
		fmul f(%UI_POWERUP+UI_BTN_M)
		fsub
		fstp PlrPowerupPos.Y
		fild UIScreenScaled.X
		fadd f(%UI_BTN_M)
		fstp PlrPowerupPos.X
		
		
		fld PlrPowerupRot
		fadd delta2
		fstp PlrPowerupRot
		mov PlrPowerupRot, rv(flAngle, PlrPowerupRot)
	.ENDIF
	ret
	
	uiMenuLogoFade:
		mov UIMenuSplashTimer, 0
		inc UIMenuSplash
		.IF (UIMenuSplash == 2)
			mov UIFade, UI_FADE_IN
			mov UIFadeCallback, OFFSET uiMenuLogoFade
			mov UIFadeVal, FLT_1
			
			invoke alSourcePlay, SndMus[20]
			invoke Vector3Copy, ADDR CamLightPos, ADDR MenuLight
			
			.IF !(GameTips & GAME_TIP_GAMMA_DISC)
				poll uiMenuLogoGamma
			.ENDIF
		.ELSEIF (UIMenuSplash == 3)
			mov UIFadeCallback, 0
		.ENDIF
		retn
		
	uiMenuLogoGamma:
		mov UIState, UI_STATE_MENU_SETTINGS_GRAPHICS_GAMMA
		retn
UI_Process ENDP

UI_Resize PROC EXPORT
	fld1
	fsub SettingsGraphicsUIScale
	fld st
	fimul ScreenHalf.X
	fstp UIScreenCntAcc.X
	fimul ScreenHalf.Y
	fstp UIScreenCntAcc.Y
	
	fld f(0.5)
	fdiv SettingsGraphicsUIScale
	fld st
	
	fsubr f(0.5)
	fld st
	fmul ScreenSizeF.X
	fistp UIScreenScaled.X
	fmul ScreenSizeF.Y
	fistp UIScreenScaled.Y

	fadd f(0.5)
	fld st
	fmul ScreenSizeF.X
	fistp UIScreenScaled.Z
	fmul ScreenSizeF.Y
	fistp UIScreenScaled.W
	ret
UI_Resize ENDP
