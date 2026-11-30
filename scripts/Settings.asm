.CONST
SettingsIniAudio			DB "Audio", 0
SettingsIniVolume			DB "Volume", 0
SettingsIniMusic			DB "Music", 0
SettingsIniSounds			DB "Sounds", 0

SettingsIniControls			DB "Controls", 0
SettingsIniInvertY			DB "InvertY", 0
SettingsIniJoystick			DB "Joystick", 0
SettingsIniJoystickSpeed	DB "JoystickSpeed", 0
SettingsIniMouseSensitivity	DB "MouseSensitivity", 0
SettingsIniRawMouse			DB "RawMouse", 0
SettingsIniMouseSmoothing	DB "MouseSmoothing", 0

; Bind settings are in main
SettingsIniIBUp				DB "IBUp", 0
SettingsIniIBDown			DB "IBDown", 0
SettingsIniIBLeft			DB "IBLeft", 0
SettingsIniIBRight			DB "IBRight", 0
SettingsIniIBLookUp			DB "IBLookUp", 0
SettingsIniIBLookDown		DB "IBLookDown", 0
SettingsIniIBLookLeft		DB "IBLookLeft", 0
SettingsIniIBLookRight		DB "IBLookRight", 0
SettingsIniIBCrouch			DB "IBCrouch", 0
SettingsIniIBGlyph			DB "IBGlyph", 0
SettingsIniIBAction			DB "IBAction", 0
SettingsIniIBConfirm		DB "IBConfirm", 0
SettingsIniIBPlayers		DB "IBPlayers", 0
SettingsIniIBPowerup		DB "IBPowerup", 0

SettingsIniJBUp				DB "JBUp", 0
SettingsIniJBDown			DB "JBDown", 0
SettingsIniJBLeft			DB "JBLeft", 0
SettingsIniJBRight			DB "JBRight", 0
SettingsIniJBLookUp			DB "JBLookUp", 0
SettingsIniJBLookDown		DB "JBLookDown", 0
SettingsIniJBLookLeft		DB "JBLookLeft", 0
SettingsIniJBLookRight		DB "JBLookRight", 0
SettingsIniJBCrouch			DB "JBCrouch", 0
SettingsIniJBGlyph			DB "JBGlyph", 0
SettingsIniJBAction			DB "JBAction", 0
SettingsIniJBConfirm		DB "JBConfirm", 0
SettingsIniJBPlayers		DB "JBPlayers", 0
SettingsIniJBPowerup		DB "JBPowerup", 0

SettingsIniGraphics			DB "Graphics", 0
SettingsIniAfterimage		DB "Afterimage", 0
SettingsIniDisplay			DB "Display", 0
SettingsIniGamma			DB "Gamma", 0
SettingsIniGammaBypass		DB "GammaBypass", 0
SettingsIniInterpolation	DB "Interpolation", 0
SettingsIniMazeCull			DB "MazeCull", 0
SettingsIniMipmaps			DB "Mipmaps", 0
SettingsIniMSAA				DB "MSAA", 0
SettingsIniNoise			DB "Noise", 0
SettingsIniParticles		DB "Particles", 0
SettingsIniPixelization		DB "Pixelization", 0
SettingsIniPosterization	DB "Posterization", 0
SettingsIniResolutionWidth	DB "Width", 0
SettingsIniResolutionHeight	DB "Height", 0
SettingsIniUIScale			DB "UIScale", 0
SettingsIniVignette			DB "Vignette", 0
SettingsIniVSync			DB "VSync", 0
SettingsIniWindowMode		DB "WindowMode", 0

SettingsIniMisc				DB "Misc", 0
SettingsIniLanguage			DB "Language", 0
SettingsIniCameraBobbing	DB "CameraBobbing", 0
SettingsIniUsername			DB "Username", 0
SettingsIniIP				DB "IP", 0
SettingsIniPort				DB "Port", 0

SettingsIni2f		DB "2.0", 0
SettingsIni1f		DB "1.0", 0
SettingsIni0n5f		DB "0.5", 0
SettingsIniEnUS		DB "en_US.bplang", 0
SettingsIniNone		DB "_", 0
SettingsIniFalse	DB "false", 0
SettingsIniTrue		DB "true", 0

SettingsLangPath	DB ".\lang\*", 0
LANGOFFSET			EQU SIZEOF SettingsLangPath - 2

SettingsRegCollectibles	DB "Collectibles", 0
SettingsRegCompass		DB "Compass", 0
SettingsRegComplete		DB "Complete", 0
SettingsRegCurCompass	DB "CurCompass", 0
SettingsRegCurGlyphs	DB "CurGlyphs", 0
SettingsRegCurLayer		DB "CurLayer", 0
SettingsRegCurWidth		DB "CurWidth", 0
SettingsRegCurHeight	DB "CurHeight", 0
SettingsRegGameTips		DB "GameTips", 0
SettingsRegHedge		DB "Hedge", 0
SettingsRegLayer		DB "Layer", 0
SettingsRegMazeW		DB "MazeW", 0
SettingsRegMazeH		DB "MazeH", 0

SettingsIniPath	DB "settings.ini", 0
SettingsRegPath DB "Software\\GreatCorn\\MASMZE-3D", 0

.DATA
SettingsAudioVolume				REAL4 1.0
SettingsAudioMusic				REAL4 1.0
SettingsAudioSounds				REAL4 1.0

SettingsControlsInvertY				BPBool FALSE
SettingsControlsJoystick			BPBool TRUE
SettingsControlsJoystickSpeed		REAL4 2.0
SettingsControlsMouseSensitivity	REAL4 0.5
SettingsControlsRawMouse			BPBool FALSE
SettingsControlsMouseSmoothing		BPBool TRUE

SettingsGraphicsAfterimage		BPBool TRUE
SettingsGraphicsDisplay			DWORD 0
SettingsGraphicsGamma			REAL4 0.5
SettingsGraphicsGammaBypass		BPBool FALSE
SettingsGraphicsInterpolation	BPBool TRUE
SettingsGraphicsMazeCull		DWORD 5
SettingsGraphicsMipmaps			BPBool TRUE
SettingsGraphicsMSAA			DWORD 4
SettingsGraphicsNoise			BPBool TRUE
SettingsGraphicsParticles		BPBool TRUE
SettingsGraphicsPixelization	DWORD 2
SettingsGraphicsPosterization	DWORD 1
SettingsGraphicsResolution		DWORD 854, 480
SettingsGraphicsUIScale			REAL4 1.0
SettingsGraphicsVignette		BPBool TRUE
SettingsGraphicsVSync			BPBool TRUE
SettingsGraphicsWindowMode		BPEnum BP_WINDOW_MODE_FULLSCREEN

SettingsMiscCameraBobbing		BPBool TRUE
SettingsMiscLanguage			DB 256 DUP (0)
SettingsMiscMultithreading		BPBool TRUE

SettingsChanged		BPBool FALSE
SettingsIniDouble	REAL8 0.0
SettingsIniPathAbs	DB 256 DUP(0)
SettingsIniString	DB 16 DUP(0)

.DATA?
SettingsRegistry HKEY ?	; Default registry key

.CODE
Settings_SetOption PROTO :BPPtr

Settings_CheckSave PROC EXPORT
	IFDEF SAVEGAME_REG
	LOCAL pcbData:DWORD, pcbVal:DWORD
	
	invoke RegCreateKeyExA, HKEY_CURRENT_USER, ADDR SettingsRegPath, 0, NULL, \
	REG_OPTION_NON_VOLATILE, KEY_READ, NULL, ADDR SettingsRegistry, NULL
	.IF (eax != ERROR_SUCCESS)
		print "Failed to create registry key.", 13, 10
		xor pax, pax
		ret
	.ENDIF
	print "Checking game save from "
	print ADDR SettingsRegPath, 13, 10
	
	mov pcbData, 1
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegComplete, 0, \
	NULL, ADDR GameComplete, ADDR pcbData
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegGameTips, 0, \
	NULL, ADDR GameTips, ADDR pcbData
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegHedge, 0, \
	NULL, ADDR MazeHedge, ADDR pcbData
	
	mov pcbData, 4
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCollectibles, 0,\
	NULL, ADDR MazeCollectibles, ADDR pcbData
	
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCurLayer, 0, \
	NULL, ADDR pcbVal, ADDR pcbData
	.IF (eax != ERROR_SUCCESS)	; Load temporary progress
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegLayer, 0, \
		NULL, ADDR pcbVal, ADDR pcbData
		.IF (eax != ERROR_SUCCESS)
			invoke RegCloseKey, SettingsRegistry
			xor pax, pax
			ret
		.ENDIF
	.ENDIF
	
	;.IF (GameState == GAME_STATE_MENU)
		invoke IntToStr, StrLayerNumPtr, pcbVal, TRUE
	;.ENDIF
	
	invoke RegCloseKey, SettingsRegistry
	mov pax, 1
	ENDIF
	ret
Settings_CheckSave ENDP

Settings_EraseSave PROC EXPORT Temporary:BPBool
	IFDEF SAVEGAME_REG
	invoke RegCreateKeyExA, HKEY_CURRENT_USER, ADDR SettingsRegPath, 0, NULL, \
	REG_OPTION_NON_VOLATILE, KEY_WRITE, NULL, ADDR SettingsRegistry, NULL
	.IF (eax != ERROR_SUCCESS)
		print "Failed to create registry key.", 13, 10
		ret
	.ENDIF
	
	.IF (Temporary)
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurCompass
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurGlyphs
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurLayer
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurWidth
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurHeight
	.ELSE
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegLayer
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCompass
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegMazeW
		invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegMazeH
	.ENDIF
	
	invoke RegCloseKey, SettingsRegistry
	ELSE
	
	ENDIF
	ret
Settings_EraseSave ENDP

Settings_IsTrue PROC EXPORT 
	.IF (SettingsIniString[0] == 116) || (SettingsIniString[0] == 84) ; t or T
		mov pax, TRUE
	.ELSE
		xor pax, pax
	.ENDIF
	ret
Settings_IsTrue ENDP

Settings_Load PROC EXPORT IniSection:BPPtr
	; Get absolute path to settings.ini
	invoke GetFullPathNameA, ADDR SettingsIniPath, LENGTH SettingsIniPathAbs, \
	ADDR SettingsIniPathAbs, 0
	IFDEF MODE_DEBUG
		print "Loading settings from "
		print ADDR SettingsIniPathAbs
		print ", section "
		print IniSection, 13, 10
	ENDIF
	
	.IF (IniSection == OFFSET SettingsIniAudio)
		; ----- AUDIO -----
		; Volume
		invoke GetPrivateProfileString, ADDR SettingsIniAudio, \
		ADDR SettingsIniVolume, ADDR SettingsIni1f, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, ADDR SettingsAudioVolume
		invoke Settings_SetOption, OFFSET SettingsAudioVolume
		; Music
		invoke GetPrivateProfileString, ADDR SettingsIniAudio, \
		ADDR SettingsIniMusic, ADDR SettingsIni1f, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, ADDR SettingsAudioMusic
		invoke Settings_SetOption, OFFSET SettingsAudioMusic
		; Sounds
		invoke GetPrivateProfileString, ADDR SettingsIniAudio, \
		ADDR SettingsIniSounds, ADDR SettingsIni1f, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, ADDR SettingsAudioSounds
		invoke Settings_SetOption, OFFSET SettingsAudioSounds
	.ELSEIF (IniSection == OFFSET SettingsIniControls)
		; ----- CONTROLS -----
		; Invert look Y
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniInvertY, ADDR SettingsIniFalse, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		mov SettingsControlsInvertY, al
		
		; Smooth look
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniMouseSmoothing, ADDR SettingsIniTrue, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		mov SettingsControlsMouseSmoothing, al
		
		; Joystick
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniJoystick, ADDR SettingsIniTrue, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsControlsJoystick)
			mov SettingsControlsJoystick, al
			invoke Settings_SetOption, OFFSET SettingsControlsJoystick
		.ENDIF
		
		; Joystick speed
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniJoystickSpeed, ADDR SettingsIni2f, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, \
		ADDR SettingsControlsJoystickSpeed
		
		; Mouse sensitivity
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniMouseSensitivity, ADDR SettingsIni0n5f, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, \
		ADDR SettingsControlsMouseSensitivity
		
		; Raw mouse
		invoke GetPrivateProfileString, ADDR SettingsIniControls, \
		ADDR SettingsIniRawMouse, ADDR SettingsIniFalse, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsControlsRawMouse)
			mov SettingsControlsRawMouse, al
			invoke Settings_SetOption, OFFSET SettingsControlsRawMouse
		.ENDIF
	.ELSEIF (IniSection == OFFSET SettingsIniGraphics)
		; ----- GRAPHICS -----
		; Afterimage
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniAfterimage, ADDR SettingsIniTrue, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsGraphicsAfterimage)
			mov SettingsGraphicsAfterimage, al
			invoke Settings_SetOption, OFFSET SettingsGraphicsAfterimage
		.ENDIF
		
		; Display device
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniDisplay, 0, ADDR SettingsIniPathAbs
		.IF (eax != SettingsGraphicsDisplay)
			mov SettingsGraphicsDisplay, eax
			invoke Settings_SetOption, OFFSET SettingsGraphicsDisplay
		.ENDIF
		
		; Gamma
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniGamma, ADDR SettingsIni0n5f, ADDR SettingsIniString,\
		9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, ADDR SettingsGraphicsGamma
		
		; Gamma bypass
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniGammaBypass, ADDR SettingsIniFalse, ADDR SettingsIniString,\
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		mov SettingsGraphicsGammaBypass, al
		
		; Animation interpolation
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniInterpolation, ADDR SettingsIniTrue, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		;.IF (al != SettingsGraphicsInterpolation)
			mov SettingsGraphicsInterpolation, al
			invoke Settings_SetOption, OFFSET SettingsGraphicsInterpolation
		;.ENDIF
		
		; Maze cull radius
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniMazeCull, SettingsGraphicsMazeCull, ADDR SettingsIniPathAbs
		.IF (eax != SettingsGraphicsMazeCull)
			mov SettingsGraphicsMazeCull, eax
			invoke Settings_SetOption, OFFSET SettingsGraphicsMazeCull
		.ENDIF
		
		; Mipmaps
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniMipmaps, ADDR SettingsIniTrue, ADDR SettingsIniString,\
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsGraphicsMipmaps)
			mov SettingsGraphicsMipmaps, al
		.ENDIF
		
		; MSAA
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniMSAA, SettingsGraphicsMSAA, ADDR SettingsIniPathAbs
		.IF (eax != SettingsGraphicsMSAA)
			mov SettingsGraphicsMSAA, eax
			invoke Settings_SetOption, OFFSET SettingsGraphicsMSAA
		.ENDIF
		
		; Noise
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniNoise, ADDR SettingsIniTrue, ADDR SettingsIniString,\
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsGraphicsNoise)
			mov SettingsGraphicsNoise, al
		.ENDIF
		
		; Particles
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniParticles, ADDR SettingsIniTrue, ADDR SettingsIniString,\
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsGraphicsParticles)
			mov SettingsGraphicsParticles, al
		.ENDIF
		
		; Pixelization
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniPixelization, SettingsGraphicsPixelization, \
		ADDR SettingsIniPathAbs
		mov SettingsGraphicsPixelization, eax
		
		; Posterization
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniPosterization, SettingsGraphicsPosterization, \
		ADDR SettingsIniPathAbs
		mov SettingsGraphicsPosterization, eax
		
		; Resolution
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniResolutionWidth, 800, ADDR SettingsIniPathAbs
		push pax
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniResolutionHeight, 600, ADDR SettingsIniPathAbs
		pop pcx
		.IF (SettingsGraphicsResolution[0] != ecx) || \
		(SettingsGraphicsResolution[4] != eax)
			mov SettingsGraphicsResolution[0], ecx
			mov SettingsGraphicsResolution[4], eax
			invoke Settings_SetOption, OFFSET SettingsGraphicsResolution
		.ENDIF
		
		; UI scale
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniUIScale, ADDR SettingsIni1f, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		invoke StrToFl, ADDR SettingsIniString, ADDR SettingsGraphicsUIScale
		invoke Settings_SetOption, OFFSET SettingsGraphicsUIScale
		
		; Vignette
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniVignette, ADDR SettingsIniTrue, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		mov SettingsGraphicsVignette, al
		
		; VSync
		invoke GetPrivateProfileString, ADDR SettingsIniGraphics, \
		ADDR SettingsIniVSync, ADDR SettingsIniTrue, ADDR SettingsIniString, \
		9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		.IF (al != SettingsGraphicsVSync)
			mov SettingsGraphicsVSync, al
			invoke Settings_SetOption, OFFSET SettingsGraphicsVSync
		.ENDIF
		
		; Window mode
		movzx eax, SettingsGraphicsWindowMode
		invoke GetPrivateProfileInt, ADDR SettingsIniGraphics, \
		ADDR SettingsIniWindowMode, eax, ADDR SettingsIniPathAbs
		.IF (al != SettingsGraphicsWindowMode)
			mov SettingsGraphicsWindowMode, al
			invoke Settings_SetOption, OFFSET SettingsGraphicsWindowMode
		.ENDIF
	.ELSEIF (IniSection == OFFSET SettingsIniMisc)
		; ----- MISC -----
		; Language
		invoke GetPrivateProfileString, ADDR SettingsIniMisc, \
		ADDR SettingsIniLanguage, ADDR SettingsIniNone, \
		ADDR SettingsMiscLanguage, 255, ADDR SettingsIniPathAbs
		.IF (SettingsMiscLanguage[0] == '_')
			call Settings_PickLanguage
		.ENDIF
		invoke Settings_SetOption, OFFSET SettingsMiscLanguage
		
		; Camera bobbing
		invoke GetPrivateProfileString, ADDR SettingsIniMisc, \
		ADDR SettingsIniCameraBobbing, ADDR SettingsIniTrue, \
		ADDR SettingsIniString, 9, ADDR SettingsIniPathAbs
		call Settings_IsTrue
		mov SettingsMiscCameraBobbing, al
		
		; Multiplayer stuff gets loaded upon opening the menu
	.ENDIF
	
	mov SettingsChanged, FALSE
	ret
Settings_Load ENDP

Settings_LoadBindings PROC EXPORT
	; Keyboard/mouse
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBUp, IBUp, ADDR SettingsIniPathAbs
	mov IBUp, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBDown, IBDown, ADDR SettingsIniPathAbs
	mov IBDown, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLeft, IBLeft, ADDR SettingsIniPathAbs
	mov IBLeft, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBRight, IBRight, ADDR SettingsIniPathAbs
	mov IBRight, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookUp, IBLookUp, ADDR SettingsIniPathAbs
	mov IBLookUp, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookDown, IBLookDown, ADDR SettingsIniPathAbs
	mov IBLookDown, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookLeft, IBLookLeft, ADDR SettingsIniPathAbs
	mov IBLookLeft, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookRight, IBLookRight, ADDR SettingsIniPathAbs
	mov IBLookRight, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBCrouch, IBCrouch, ADDR SettingsIniPathAbs
	mov IBCrouch, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBGlyph, IBGlyph, ADDR SettingsIniPathAbs
	mov IBGlyph, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBAction, IBAction, ADDR SettingsIniPathAbs
	mov IBAction, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBConfirm, IBConfirm, ADDR SettingsIniPathAbs
	mov IBConfirm, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBPlayers, IBPlayers, ADDR SettingsIniPathAbs
	mov IBPlayers, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniIBPowerup, IBPowerup, ADDR SettingsIniPathAbs
	mov IBPowerup, eax
	
	; Joystick
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBUp, JBUp, ADDR SettingsIniPathAbs
	mov JBUp, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBDown, JBDown, ADDR SettingsIniPathAbs
	mov JBDown, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLeft, JBLeft, ADDR SettingsIniPathAbs
	mov JBLeft, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBRight, JBRight, ADDR SettingsIniPathAbs
	mov JBRight, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookUp, JBLookUp, ADDR SettingsIniPathAbs
	mov JBLookUp, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookDown, JBLookDown, ADDR SettingsIniPathAbs
	mov JBLookDown, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookLeft, JBLookLeft, ADDR SettingsIniPathAbs
	mov JBLookLeft, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookRight, JBLookRight, ADDR SettingsIniPathAbs
	mov JBLookRight, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBCrouch, JBCrouch, ADDR SettingsIniPathAbs
	mov JBCrouch, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBGlyph, JBGlyph, ADDR SettingsIniPathAbs
	mov JBGlyph, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBAction, JBAction, ADDR SettingsIniPathAbs
	mov JBAction, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBConfirm, JBConfirm, ADDR SettingsIniPathAbs
	mov JBConfirm, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBPlayers, JBPlayers, ADDR SettingsIniPathAbs
	mov JBPlayers, eax
	invoke GetPrivateProfileInt, ADDR SettingsIniControls, \
	ADDR SettingsIniJBPowerup, JBPowerup, ADDR SettingsIniPathAbs
	mov JBPowerup, eax
	ret
Settings_LoadBindings ENDP

Settings_LoadGame PROC EXPORT
	IFDEF SAVEGAME_REG
	LOCAL pcbData:DWORD
	
	invoke RegCreateKeyExA, HKEY_CURRENT_USER, ADDR SettingsRegPath, 0, NULL, \
	REG_OPTION_NON_VOLATILE, KEY_READ, NULL, ADDR SettingsRegistry, NULL
	.IF (eax != ERROR_SUCCESS)
		print "Failed to create registry key.", 13, 10
		xor pax, pax
		ret
	.ENDIF
	print "Loading game from "
	print ADDR SettingsRegPath, 13, 10
	
	mov pcbData, 4
	invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCurLayer, 0, \
	NULL, ADDR MazeLayer, ADDR pcbData
	.IF (eax == ERROR_SUCCESS)	; Load temporary progress
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCurWidth, 0,\
		NULL, ADDR MazeSize[0], ADDR pcbData
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCurHeight,0,\
		NULL, ADDR MazeSize[4], ADDR pcbData
		
		mov pcbData, 1
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCurGlyphs,0,\
		NULL, ADDR PlrGlyphs, ADDR pcbData
		invoke RegQueryValueExA, SettingsRegistry,ADDR SettingsRegCurCompass,0,\
		NULL, ADDR PlrItems, ADDR pcbData
		
		vinvoke UI_ShowSubtitles, StrCCLoad, UISubDur
		
		invoke alSourcePlay, SndDistress
		
		.IF (MazeLayer > 1) && !(rv(nRand, 16))
			dec MazeLayer
		.ENDIF
	.ELSE
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegLayer, 0, \
		NULL, ADDR MazeLayer, ADDR pcbData
		.IF (eax != ERROR_SUCCESS)
			print "Failed to read layer value (DWORD).", 13, 10
			print str$(MazeLayer), 13, 10
			invoke RegCloseKey, SettingsRegistry
			xor pax, pax
			ret
		.ENDIF
		
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegMazeW, 0, \
		NULL, ADDR MazeSize[0], ADDR pcbData
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegMazeH, 0, \
		NULL, ADDR MazeSize[4], ADDR pcbData
		
		mov pcbData, 1
		invoke RegQueryValueExA, SettingsRegistry, ADDR SettingsRegCompass, 0, \
		NULL, ADDR PlrItems, ADDR pcbData
		
		mov MazeCheck, MAZE_CHECK_SAVED
	.ENDIF
	
	invoke RegCloseKey, SettingsRegistry
	mov pax, TRUE
	ELSE
	
	ENDIF
	ret
Settings_LoadGame ENDP

Settings_PickLanguage PROC EXPORT
	LOCAL lang:LANGID, dwBytesRead:DWORD ; Needed for old WinAPI
	LOCAL fFind:WIN32_FIND_DATAA, hFind:BPPtr, langStr[32]:BYTE, hFile:BPPtr
	LOCAL idStr[8]:BYTE, found:BPBool
	invoke GetUserDefaultUILanguage
	mov lang, ax
	
	mov found, FALSE
	
	print str$(eax), 13, 10
	
	invoke FindFirstFile, OFFSET SettingsLangPath, ADDR fFind
	mov hFind, pax
	
	settingsLangEnum:
	.IF !(fFind.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)
		invoke RtlZeroMemory, ADDR langStr, 32
		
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
		
		; Find beginning of str and format so that we can read
		xor pax, pax
		xor pcx, pcx
		xor pdx, pdx
		.WHILE (pax < 32)
			.IF (langStr[pax] == 13) || (langStr[pax] == 10)
				.IF (pcx == 2)
					mov langStr[pax], 0
				.ELSE
					mov pcx, 1
				.ENDIF
			.ELSEIF (pcx == 1)
				mov pcx, 2
				mov pdx, pax
			.ENDIF
			inc pax
		.ENDW
		pushad
		print ADDR langStr[pdx], 13, 10
		popad
		
		invoke StrToInt, ADDR langStr[pdx]
		.IF (lang == ax)
			print str$(eax), 13, 10
			invoke StrLength, ADDR fFind.cFileName
			invoke RtlMoveMemory, ADDR SettingsMiscLanguage, \
			ADDR fFind.cFileName[LANGOFFSET], pax
			
			mov found, TRUE
			jmp settingsLangFinish
		.ENDIF
	.ENDIF
	invoke FindNextFile, hFind, ADDR fFind
	cmp pax, 0
	jne settingsLangEnum
	
	settingsLangFinish:
	invoke FindClose, hFind
	
	.IF !(found)
		invoke RtlMoveMemory, ADDR SettingsMiscLanguage, ADDR SettingsIniEnUS, \
		SIZEOF SettingsIniEnUS
	.ENDIF
	ret
Settings_PickLanguage ENDP

Settings_Save PROC EXPORT IniSection:BPPtr	
	mov SettingsChanged, FALSE
	print "Saving settings to section "
	print IniSection
	print " in "
	print ADDR SettingsIniPathAbs, 13, 10
	.IF (IniSection == OFFSET SettingsIniAudio)
		; Volume
		invoke WritePrivateProfileStringA, ADDR SettingsIniAudio, \
		ADDR SettingsIniVolume, real4$(SettingsAudioVolume), \
		ADDR SettingsIniPathAbs
		; Music
		invoke WritePrivateProfileStringA, ADDR SettingsIniAudio, \
		ADDR SettingsIniMusic, real4$(SettingsAudioMusic), \
		ADDR SettingsIniPathAbs
		; Sounds
		invoke WritePrivateProfileStringA, ADDR SettingsIniAudio, \
		ADDR SettingsIniSounds, real4$(SettingsAudioSounds), \
		ADDR SettingsIniPathAbs
	.ELSEIF (IniSection == OFFSET SettingsIniControls)
		; Mouse sensitivity
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniMouseSensitivity, \
		real4$(SettingsControlsMouseSensitivity), ADDR SettingsIniPathAbs
		
		; Invert look Y
		.IF (SettingsControlsInvertY)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniInvertY, pax, ADDR SettingsIniPathAbs
		
		; Use raw mouse
		.IF (SettingsControlsRawMouse)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniRawMouse, pax, ADDR SettingsIniPathAbs
		
		; Mouse smoothing
		.IF (SettingsControlsMouseSmoothing)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniMouseSmoothing, pax, ADDR SettingsIniPathAbs
		
		; Use joystick
		.IF (SettingsControlsJoystick)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniJoystick, pax, ADDR SettingsIniPathAbs
		
		; Joystick speed
		invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
		ADDR SettingsIniJoystickSpeed, \
		real4$(SettingsControlsJoystickSpeed), ADDR SettingsIniPathAbs
		
		; Bindings
		call Settings_SaveBindings
	.ELSEIF (IniSection == OFFSET SettingsIniGraphics)
		; Resolution
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniResolutionWidth, \
		str$(SettingsGraphicsResolution[0]), ADDR SettingsIniPathAbs
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniResolutionHeight, \
		str$(SettingsGraphicsResolution[4]), ADDR SettingsIniPathAbs
		
		; Window mode
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniWindowMode, ubyte$(SettingsGraphicsWindowMode), \
		ADDR SettingsIniPathAbs
		
		; Display device
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniDisplay, str$(SettingsGraphicsDisplay), \
		ADDR SettingsIniPathAbs
		
		; VSync
		.IF (SettingsGraphicsVSync)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniVSync, pax, ADDR SettingsIniPathAbs
		
		; UI scale
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniUIScale, real4$(SettingsGraphicsUIScale), \
		ADDR SettingsIniPathAbs
		
		; Maze cull radius
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniMazeCull, str$(SettingsGraphicsMazeCull), \
		ADDR SettingsIniPathAbs
		
		; Gamma
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniGamma, real4$(SettingsGraphicsGamma), \
		ADDR SettingsIniPathAbs
		
		; Gamma bypass
		.IF (SettingsGraphicsGammaBypass)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniGammaBypass, pax, ADDR SettingsIniPathAbs
		
		; MSAA
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniMSAA, str$(SettingsGraphicsMSAA), \
		ADDR SettingsIniPathAbs
		
		; Pixelization
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniPixelization, str$(SettingsGraphicsPixelization), \
		ADDR SettingsIniPathAbs
		
		; Posterization
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniPosterization, str$(SettingsGraphicsPosterization), \
		ADDR SettingsIniPathAbs
		
		; Afterimage
		.IF (SettingsGraphicsAfterimage)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniAfterimage, pax, ADDR SettingsIniPathAbs
		
		; Particles
		.IF (SettingsGraphicsParticles)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniParticles, pax, ADDR SettingsIniPathAbs
		
		; Animation interpolation
		.IF (SettingsGraphicsInterpolation)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniGraphics, \
		ADDR SettingsIniInterpolation, pax, ADDR SettingsIniPathAbs
	.ELSEIF (IniSection == OFFSET SettingsIniMisc)
		.IF (SettingsMiscCameraBobbing)
			lea pax, SettingsIniTrue
		.ELSE
			lea pax, SettingsIniFalse
		.ENDIF
		invoke WritePrivateProfileStringA, ADDR SettingsIniMisc, \
		ADDR SettingsIniCameraBobbing, pax, ADDR SettingsIniPathAbs
		
		invoke WritePrivateProfileStringA, ADDR SettingsIniMisc, \
		ADDR SettingsIniUsername, ADDR NetPlayers[0].Username, \
		ADDR SettingsIniPathAbs
		invoke WritePrivateProfileStringA, ADDR SettingsIniMisc, \
		ADDR SettingsIniIP, ADDR NetServerAddr, ADDR SettingsIniPathAbs
		invoke WritePrivateProfileStringA, ADDR SettingsIniMisc, \
		ADDR SettingsIniPort, ADDR NetPortStr, ADDR SettingsIniPathAbs
	.ENDIF
	ret
Settings_Save ENDP

Settings_SaveBindings PROC EXPORT
	; Keyboard/mouse
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBUp, str$(IBUp), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBDown, str$(IBDown), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLeft, str$(IBLeft), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBRight, str$(IBRight), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookUp, str$(IBLookUp), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookDown, str$(IBLookDown), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookLeft, str$(IBLookLeft), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBLookRight, str$(IBLookRight), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBCrouch, str$(IBCrouch), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBGlyph, str$(IBGlyph), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBAction, str$(IBAction), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBConfirm, str$(IBConfirm), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBPlayers, str$(IBPlayers), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniIBPowerup, str$(IBPowerup), ADDR SettingsIniPathAbs
	
	; Joystick
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBUp, str$(JBUp), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBDown, str$(JBDown), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLeft, str$(JBLeft), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBRight, str$(JBRight), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookUp, str$(JBLookUp), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookDown, str$(JBLookDown), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookLeft, str$(JBLookLeft), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBLookRight, str$(JBLookRight), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBCrouch, str$(JBCrouch), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBGlyph, str$(JBGlyph), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBAction, str$(JBAction), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBConfirm, str$(JBConfirm), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBPlayers, str$(JBPlayers), ADDR SettingsIniPathAbs
	invoke WritePrivateProfileStringA, ADDR SettingsIniControls, \
	ADDR SettingsIniJBPowerup, str$(JBPowerup), ADDR SettingsIniPathAbs
	
	ret
Settings_SaveBindings ENDP

Settings_SaveEnum PROC EXPORT ValStr:BPPtr, ValPtr:BPPtr, ValSize:BPPtr
	IFDEF SAVEGAME_REG
	invoke RegCreateKeyExA, HKEY_CURRENT_USER, ADDR SettingsRegPath, 0, NULL, \
	REG_OPTION_NON_VOLATILE, KEY_WRITE, NULL, ADDR SettingsRegistry, NULL
	
	invoke RegSetValueExA, SettingsRegistry, ValStr, 0, REG_BINARY, ValPtr, \
	ValSize
	
	invoke RegCloseKey, SettingsRegistry
	ENDIF
	ret
Settings_SaveEnum ENDP

Settings_SaveGame PROC EXPORT Temporary:BPBool
	IFDEF SAVEGAME_REG
	LOCAL bVal:BYTE
	invoke RegCreateKeyExA, HKEY_CURRENT_USER, ADDR SettingsRegPath, 0, NULL, \
	REG_OPTION_NON_VOLATILE, KEY_WRITE, NULL, ADDR SettingsRegistry, NULL
	.IF (eax != ERROR_SUCCESS)
		print "Failed to create registry key.", 13, 10
		ret
	.ENDIF
	
	.IF (Temporary)
		mov al, PlrItems
		and al, MAZE_ITEM_COMPASS
		.IF (al)
			mov bVal, al
			invoke RegSetValueExA, SettingsRegistry,ADDR SettingsRegCurCompass,\
			0, REG_BINARY, ADDR bVal, 1
		.ELSE
			invoke RegDeleteValueA, SettingsRegistry, ADDR SettingsRegCurCompass
		.ENDIF
		
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegCurGlyphs, 0, \
		REG_BINARY, ADDR PlrGlyphs, 1
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegCurLayer, 0, \
		REG_DWORD, ADDR MazeLayer, 4
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegCurWidth, 0, \
		REG_DWORD, ADDR MazeSize[0], 4
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegCurHeight, 0, \
		REG_DWORD, ADDR MazeSize[4], 4
	.ELSE
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegLayer, 0, \
		REG_DWORD, ADDR MazeLayer, 4
		
		mov al, PlrItems
		and al, MAZE_ITEM_COMPASS
		.IF (al)
			mov bVal, al
			invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegCompass, \
			0, REG_BINARY, ADDR bVal, 1
		.ENDIF
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegMazeW, 0, \
		REG_DWORD, ADDR MazeSize[0], 4
		invoke RegSetValueExA, SettingsRegistry, ADDR SettingsRegMazeH, 0, \
		REG_DWORD, ADDR MazeSize[4], 4
	.ENDIF
	
	invoke RegCloseKey, SettingsRegistry
	ELSE
		
	ENDIF
	ret
Settings_SaveGame ENDP

Settings_SetMSAA PROC
	;   Haven't found a way to set it in the middle of the game without 
	; recreating the form, reloading the assets etc.
	ret
Settings_SetMSAA ENDP

Settings_SetOption PROC EXPORT OptionPtr:BPPtr
	LOCAL paxVal:BPPtr
	mov paxVal, pax
	
	mov SettingsChanged, TRUE
	print "Setting option: "
	.IF (OptionPtr == OFFSET SettingsAudioVolume)
		print "audio/volume", 13, 10
		IFDEF AUDIO_OPENAL
		.IF (AudioDevice)
			invoke alListenerf, AL_GAIN, SettingsAudioVolume
		.ENDIF
		ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsAudioMusic)
		print "audio/music", 13, 10
		IFDEF AUDIO_OPENAL
		.IF (AudioDevice)
			invoke SndSetBusGain, OFFSET SettingsAudioMusic
		.ENDIF
		ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsAudioSounds)
		print "audio/music", 13, 10
		IFDEF AUDIO_OPENAL
		.IF (AudioDevice)
			invoke SndSetBusGain, OFFSET SettingsAudioSounds
		.ENDIF
		ENDIF
		
	.ELSEIF (OptionPtr == OFFSET SettingsControlsJoystick)
		print "controls/joystick", 13, 10
		.IF (FMain.Handle)
			mov al, FMain.InputFlags
			.IF (SettingsControlsJoystick)
				or al, JOYSTICK_RAW
			.ELSE
				and al, not JOYSTICK_RAW
			.ENDIF
			invoke bpSetInputFlags, OFFSET FMain, al
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsControlsRawMouse)
		print "controls/raw mouse", 13, 10
		.IF (FMain.Handle)
			mov al, FMain.InputFlags
			.IF (SettingsControlsRawMouse)
				or al, MOUSE_RAW
			.ELSE
				and al, not MOUSE_RAW
			.ENDIF
			invoke bpSetInputFlags, OFFSET FMain, al
		.ENDIF
		
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsAfterimage)
		print "graphics/afterimage", 13, 10
		;mov FXReadPixelsTest, FX_RP_UNTESTED
		.IF (FMain.Handle)
			invoke FX_SetAfterimage, FX_AFTERIMAGE_AMOUNT
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsDisplay)
		print "graphics/display", 13, 10
		.IF (FMain.Handle)
			invoke bpSetDisplayDevice, ADDR FMain, SettingsGraphicsDisplay
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsInterpolation)
		print "graphics/interpolation", 13, 10
		.IF (SettingsGraphicsInterpolation)
			mov al, ANIM_INTERPOLATION
			mov cl, BP_INTERPOLATE_LINEAR
		.ELSE
			mov al, BP_INTERPOLATE_CONSTANT
			mov cl, BP_INTERPOLATE_CONSTANT
		.ENDIF
		mov HBDAnimPlr.Interpolation, al
		mov HDLAnimPlr.Interpolation, al
		mov KubaleAnimPlr.Interpolation, al
		mov MotryaAnimPlr.Interpolation, al
		mov ShilbrikAnimPlr.Interpolation, al
		mov TramAnimPlr.Interpolation, cl
		mov VebraAnimPlr.Interpolation, cl
		mov VirdyaAnimPlr.Interpolation, al
		mov WmblykAnimPlr.Interpolation, al
		
		xor pcx, pcx
		.WHILE (pcx < SIZEOF NetPlayersAnim)
			mov NetPlayersAnim[pcx].Interpolation, al
			add pcx, SIZEOF BPAnimPlayer
		.ENDW
		
		xor pcx, pcx
		.WHILE (pcx < SIZEOF Vagues)
			mov Vagues[pcx].AnimPlr.Interpolation, al
			add pcx, SIZEOF Vague
		.ENDW
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsMSAA)
		print "graphics/msaa", 13, 10
		call Settings_SetMSAA
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsPixelization)
		print "graphics/pixelization", 13, 10
		;mov FXReadPixelsTest, FX_RP_UNTESTED
		.IF (FMain.Handle)
			call FX_Resize
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsPosterization)
		print "graphics/posterization", 13, 10
		;mov FXReadPixelsTest, FX_RP_UNTESTED
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsResolution)
		print "graphics/resolution", 13, 10
		.IF (FMain.Handle)
			mov eax, SettingsGraphicsResolution[4]
			shl eax, 2
			or eax, SettingsGraphicsResolution[0]
			.IF (FMain.WindowMode != BP_WINDOW_MODE_FULLSCREEN)
				invoke bpSetScreenSize, ADDR FMain, \
				SettingsGraphicsResolution[0], SettingsGraphicsResolution[4]
			.ELSE
				invoke Vector2Copy, ADDR FMain.WindowSize, \
				ADDR SettingsGraphicsResolution
				invoke bpScreenToWindowSize, ADDR FMain, \
				ADDR FMain.WindowSize
			.ENDIF
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsUIScale)
		print "graphics/ui scale", 13, 10
		call UI_Resize
		
		mov pax, paxVal
		.IF (UIFocus != ah)
			mov ecx, SettingsGraphicsUIScale
			mov UIScaleReal, ecx
		.ENDIF
		.IF (UIPressed != ah)
			bpMEM32 UIScaleForMouse, SettingsGraphicsUIScale
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsVSync)
		print "graphics/vsync", 13, 10
		.IF (wglSwapIntervalEXT) && (FMain.GraphicsContext)
			.IF (SettingsGraphicsVSync)
				;mov FMain.MessageTimeout, INFINITE	; breaks menus
				push -1	; -1 for adaptive
			.ELSE
				;mov FMain.MessageTimeout, 0
				push 0
			.ENDIF
			call wglSwapIntervalEXT
		.ENDIF
	.ELSEIF (OptionPtr == OFFSET SettingsGraphicsWindowMode)
		print "graphics/window mode", 13, 10
		.IF (FMain.Handle)
			invoke bpSetWindowMode, ADDR FMain, SettingsGraphicsWindowMode
		.ENDIF
		
	.ELSEIF (OptionPtr == OFFSET SettingsMiscCameraBobbing)
		print "misc/camera bobbing", 13, 10
		invoke Settings_Save, OFFSET SettingsIniMisc
	.ELSEIF (OptionPtr == OFFSET SettingsMiscLanguage)
		print "misc/language", 13, 10
		invoke RtlMoveMemory, \
		OFFSET SettingsMiscLanguage + LANGOFFSET,
		OFFSET SettingsMiscLanguage,SIZEOF SettingsMiscLanguage - LANGOFFSET
		invoke RtlMoveMemory, OFFSET SettingsMiscLanguage,
		OFFSET SettingsLangPath, LANGOFFSET
		print OFFSET SettingsMiscLanguage, 13, 10
		.IF (FMain.Handle)
			call FreeStrings
			invoke LoadStrings, OFFSET SettingsMiscLanguage
			invoke glDeleteTextures, 255, OFFSET bpDefaultFont
			invoke bpLoadFont, StrLangFontPath, OFFSET bpDefaultFont
			
			;invoke IntToStr, StrLayerNumPtr, MazeLayer, TRUE
			call Settings_CheckSave
			mov UISubtitlesStr, 0
		.ENDIF
	.ENDIF
	ret
Settings_SetOption ENDP
