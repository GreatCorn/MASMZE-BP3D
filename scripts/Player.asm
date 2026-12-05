ENUML
	E PLAYER_STATE_GAME
	E PLAYER_STATE_ENTER
	E PLAYER_STATE_EXIT
	E PLAYER_STATE_EXIT_END
	E PLAYER_STATE_EXITING
	
	; Wmblyk strangle minigame
	E PLAYER_STATE_STRANGLE
	E PLAYER_STATE_GETUP
	
	E PLAYER_STATE_DYING
	E PLAYER_STATE_DEAD
	
	E PLAYER_STATE_TRAM
	
	; Intro-related
	E PLAYER_STATE_INTRO_DARK
	E PLAYER_STATE_INTRO_CITY
	E PLAYER_STATE_INTRO_TEXT1
	E PLAYER_STATE_INTRO_OUTSKIRTS
	E PLAYER_STATE_INTRO_TEXT2
	E PLAYER_STATE_INTRO_WOODS
	E PLAYER_STATE_INTRO_TEXT3
	
	E PLAYER_STATE_STOP
	E PLAYER_STATE_ETC
	
	; Net-related (>=17)
	E PLAYER_STATE_SPECTATE
	E PLAYER_STATE_COMPLETED
	E PLAYER_STATE_LIMBO	; Everyone dead, game loading or etc
	E PLAYER_STATE_LEADERBOARD_PREPARE
	E PLAYER_STATE_LEADERBOARD
	
.CONST
CamHeight		REAL4 1.2
PlrSpeedCrouch	REAL4 2.0
PlrSpeedWalk	REAL4 3.6
	
.DATA
; Movement and transformation
CamPos			Vector3 <>	; Real camera position
CamPosI			Vector3 <>	; Real rounded (FPU_ROUND_ROUND) position
CamPosL			Vector3 <>	; Displayed (lerped) camera position
CamPosP			Vector3 <>	; Previous frame camera position
CamRot			Vector3 <>
CamRotL			Vector3 <>
CamRotSmooth	REAL4 16.0
CamForward		Vector3 <>
PlrCanControl	BPBool TRUE
PlrCrouch		REAL4 0.0
PlrForward		Vector3 <>
PlrUp			Vector3 <0.0, 1.0, 0.0>	; Up vector for AL_ORIENTATION
PlrHeightOffset	REAL4 0.0
PlrPowerup		BPEnum MAZE_POWERUP_NONE
PlrPowerupDur	REAL4 1.0
PlrPowerupRot	REAL4 0.0
PlrPowerupPos	Vector2 <>
PlrPowerupVal	REAL4 0.0	; Random utility val
PlrRight		Vector3 <>
PlrSpeed		REAL4 0.0	; Current absolute player speed
PlrSpeedScaled	REAL4 0.0	; Current scaled player speed (0.0 - PlrSpeedWalk)
PlrSpeedMul		REAL4 1.0

CamAnimPlr		BPAnimPlayer <>
CamBillboard	Vector2 <>
CamPosA			Vector3 <>
CamRotA			Vector3 <>

CamLightPos		Vector4 <0.0, 0.0, 0.0, 1.0>
CamFOV			REAL4 75.0
CamBaseFOV		REAL4 75.0
PlrGlyphs		DWORD 7
PlrGlyphsInMaze	DWORD 0
PlrGlyphPos		Vector3 7 DUP (<>)
PlrGlyphRot		REAL4 7 DUP (0.0)
PlrHeal			REAL4 1.0
PlrHealth		REAL4 1.0
PlrPlayStep		BPBool FALSE


PlrCollide		BPBool TRUE
PlrItems		BPEnum 0
PlrCompassRot	REAL4 0.0
PlrCompassVel	REAL4 0.0
PlrProcessCompass BPBool FALSE

PlrMouseCool	DWORD 10	; Mouse cooldown frames

PlrState			DWORD PLAYER_STATE_ETC
PlrStateTimer		REAL4 0.0

PlrStepGain			REAL4 1.0
PlrStepPitch		REAL4 1.0
PlrStepPtr			BPPtr OFFSET SndStep

PlrPartRain		ParticleSystem	<>
PlrPartRainB	ParticleSystem	<>
PlrRainBlood	BPBool FALSE

.CODE
Plr_FreezeTime PROTO :BPBool, :DWORD
Plr_Shake PROTO :REAL4
Plr_Sledgehammer PROTO :BPPtr

Plr_CalculateAxes PROC EXPORT
	fld CamRotL.Y
	fsincos
	fst PlrForward.Z
	fchs
	fstp PlrRight.X
	fst PlrForward.X
	fstp PlrRight.Z
	
	fld CamRotL.X
	fsincos
	fld st
	fmul PlrForward.X
	fstp CamForward.X
	fmul PlrForward.Z
	fstp CamForward.Z
	fchs
	fstp CamForward.Y

	
	; Get billboard
	fld CamRotL.X
	fmul R2D
	fchs
	fstp CamBillboard.X
	fld CamRotL.Y
	fadd PI
	fmul R2D
	fstp CamBillboard.Y
	ret
Plr_CalculateAxes ENDP

Plr_Control PROC EXPORT
	LOCAL flVal:REAL4, movSpd:REAL4, velocity:Vector3
	; Prepare movement from generic axes
	fld InputAxes[0]
	fsub InputAxes[4]
	fstp InputMovement.Y
	fld InputAxes[12]
	fsub InputAxes[8]
	fstp InputMovement.X
	
	call Plr_ControlLook
	
	; Clamp movement magnitude
	mov flVal, rv(Vector2LengthSqr, ADDR InputMovement)
	fcmp flVal, f(1)
	.IF (!Carry?)
		fld flVal
		fsqrt
		fld st
		fld InputMovement.X
		fdivr
		fstp InputMovementClamped.X
		fld InputMovement.Y
		fdivr
		fstp InputMovementClamped.Y
	.ELSE
		invoke Vector2Copy, ADDR InputMovementClamped, ADDR InputMovement
	.ENDIF
	
	.IF (InputCrouch) || (MazeCrevice == 2)	; Handle crouching
		mov PlrCrouch, rv(flLerp, PlrCrouch, f(0.5), delta20)
	.ELSE
		mov PlrCrouch, rv(flLerp, PlrCrouch, 0, delta20)
		fcmp PlrCrouch, f(0.01)
		.IF (Carry?)
			mov PlrCrouch, 0
		.ENDIF
	.ENDIF
	.IF (PlrCrouch)		; Choose movement speed
		bpMEM32 movSpd, PlrSpeedCrouch
	.ELSE
		bpMEM32 movSpd, PlrSpeedWalk
	.ENDIF
	
	fld movSpd
	fmul PlrSpeedMul
	fstp movSpd
	
	; Move
	fld InputMovementClamped.X
	fmul movSpd
	fmul deltaTime
	fstp flVal
	invoke Vector32DCopy, ADDR velocity, ADDR PlrRight
	invoke Vector32DMulF, ADDR velocity, flVal
	invoke Vector32DAdd, ADDR CamPos, ADDR velocity	; X movement
	fld InputMovementClamped.Y
	fmul movSpd
	fmul deltaTime
	fstp flVal
	invoke Vector32DCopy, ADDR velocity, ADDR PlrForward
	invoke Vector32DMulF, ADDR velocity, flVal
	invoke Vector32DAdd, ADDR CamPos, ADDR velocity	; Y movement
	fld CamHeight
	fsub PlrCrouch
	fstp CamPos.Y
	
	; Tilt
	.IF (SettingsMiscCameraBobbing)
		fld InputMovementClamped.X
		fmul f(0.02)
		fstp flVal
		mov CamRot.Z, rv(flLerp, CamRot.Z, flVal, delta10)
	.ENDIF
	
	; Glyphs
	.IF (PlrState == PLAYER_STATE_GAME) && (InputGlyph) \
	&& (GameState == GAME_STATE_GAME) && (NetSock || !(MazeCheck))
		.IF (PlrGlyphs)
			vinvoke Plr_PlaceGlyph, OFFSET CamPos, CamRot.Y, NetSock
		.ENDIF
		.IF !(PlrGlyphs)
			vinvoke UI_ShowSubtitles, StrCCGlyphsNone, UISubDur
		.ENDIF
		
		mov InputGlyph, 0
	.ENDIF
	
	mov PlrSpeedMul, FLT_1
	
	; Powerups
	.IF (PlrPowerup)
		.IF (InputPowerup) && (PlrPowerupDur) && (PlrState == PLAYER_STATE_GAME)
			.IF (PlrPowerup == MAZE_POWERUP_SLEDGEHAMMER)
				; No auto retrigger
				mov InputPowerup, FALSE
				
				; velocity is stand-in for cell position, later global world pos
				invoke Vector32DSet, ADDR velocity, MazePlrPos.X, MazePlrPos.Y
				
				; Determine direction
				xor pdx, pdx
				
				mov eax, PlrForward.X
				and eax, not FLT_NEG
				mov ecx, PlrForward.Z
				and ecx, not FLT_NEG
				fcmp eax, ecx
				.IF (Carry?)	; Abs(Fwd.X) < Abs(Fwd.Z)
					.IF (PlrForward.Z & FLT_NEG)
						mov dl, MAZE_FREE_UP
					.ELSE
						mov dl, MAZE_FREE_DOWN
					.ENDIF
				.ELSE
					.IF (PlrForward.X & FLT_NEG)
						mov dl, MAZE_FREE_LEFT
					.ELSE
						mov dl, MAZE_FREE_RIGHT
					.ENDIF
				.ENDIF
				
				mov eax, MazeSize[8]
				mov ecx, MazeSize[12]
				push pdx
				.IF (dl == MAZE_FREE_DOWN) && (SDWORD PTR velocity.Z < ecx)
					inc velocity.Z
				.ELSEIF (dl == MAZE_FREE_RIGHT) && (SDWORD PTR velocity.X < eax)
					inc velocity.X
				.ELSEIF ((dl != MAZE_FREE_UP) || (SDWORD PTR velocity.Z <= 0)) \
				&& ((dl != MAZE_FREE_LEFT) || (SDWORD PTR velocity.X <= 0))
					; Edge walls, can't break
					invoke alSourcePlay, SndMistake
					vinvoke UI_ShowSubtitles, StrCCWallCantBreak, UISubDur
					pop pdx
					jmp plrControlPowerupSkip
				.ENDIF
				invoke Maze_GetCellI, velocity.X, velocity.Z
				pop flVal
				
				Vector32DPush velocity
				
				shl velocity.X, 1
				shl velocity.Z, 1
				
				.IF (flVal == MAZE_FREE_RIGHT) || (flVal == MAZE_FREE_LEFT)
					and al, MAZE_CELL_PASSLEFT
					inc velocity.Z
				.ELSE
					and al, MAZE_CELL_PASSTOP
					inc velocity.X
				.ENDIF
				
				.IF !(al)
					invoke Vector32DF, ADDR velocity
					invoke Plr_Sledgehammer, ADDR velocity
					
					bpMEM32 PlrPowerupVal, f(0.05)
					
					fld PlrPowerupDur
					fsub f(0.51)
					fstp PlrPowerupDur
					
					Vector32DPop velocity
					print str$(velocity.X), 9
					print str$(velocity.Z), 13, 10
					
					.IF (MazeAirlocks)
						Vector32DPush velocity
						bpMEM32 velocity.Y, velocity.Z
						shl velocity.X, 1
						shl velocity.Y, 1
						inc velocity.X
						inc velocity.Y
						invoke Vector2F, ADDR velocity
						xor pdx, pdx
						.WHILE (pdx < MazeAirlocks)
							mov velocity.Z, rv(Vector2DistanceSqr, ADDR MazeAirlockPos[pdx*8], ADDR velocity)
							fcmp velocity.Z, f(1)
							.IF (Carry?)
								Vector32DPop velocity
								jmp plrControlPowerupSkip
							.ENDIF
							.IF (MazeAirlockVertical[pdx])
								push velocity.X
								fld velocity.X
								fsub f(2)
								fstp velocity.X
								mov velocity.Z, rv(Vector2DistanceSqr, ADDR MazeAirlockPos[pdx*8], ADDR velocity)
								pop velocity.X
							.ELSE
								push velocity.Y
								fld velocity.Y
								fsub f(2)
								fstp velocity.Y
								mov velocity.Z, rv(Vector2DistanceSqr, ADDR MazeAirlockPos[pdx*8], ADDR velocity)
								pop velocity.Y
							.ENDIF
							fcmp velocity.Z, f(1)
							.IF (Carry?)
								Vector32DPop velocity
								jmp plrControlPowerupSkip
							.ENDIF
							inc pdx
						.ENDW
						Vector32DPop velocity
					.ENDIF
					
					invoke Maze_GetCellI, velocity.X, velocity.Z
					.IF (flVal == MAZE_FREE_RIGHT) || (flVal == MAZE_FREE_LEFT)
						or al, MAZE_CELL_PASSLEFT
					.ELSE
						or al, MAZE_CELL_PASSTOP
					.ENDIF
					invoke Maze_SetCellPublicI, velocity.X, velocity.Z, al
				.ELSE
					Vector32DPop velocity
				.ENDIF
			.ELSEIF (PlrPowerup == MAZE_POWERUP_CAMERA)
				fcmp PlrPowerupVal, f(0.2)
				.IF (Carry?)
					mov PlrPowerupVal, FLT_1
					
					fld PlrPowerupDur
					fsub f(0.21)
					fstp PlrPowerupDur
					
					invoke alSourcePlay, SndCamera
					mov DrawWireframe, TRUE
					
					mov movSpd, 0
					.IF (Virdya) && (Virdya != VIRDYA_COVER)
						mov flVal, \
						vrv(Vector32DDistanceSqr,OFFSET CamPos,OFFSET VirdyaPos)
						fcmp flVal, f(8)
						.IF (Carry?)
							mov flVal, vrv(Plr_FrustumDot, OFFSET VirdyaPos)
							fcmp flVal, f(0.2)
							.IF (!Carry?)
								mov Virdya, VIRDYA_BLIND
								mov movSpd, 1
							.ENDIF
						.ENDIF
					.ENDIF
					.IF (Wmblyk == WMBLYK_WALK)
						mov flVal, \
						vrv(Vector32DDistanceSqr,OFFSET CamPos,OFFSET WmblykPos)
						fcmp flVal, f(8)
						.IF (Carry?)
							mov flVal, vrv(Plr_FrustumDot, OFFSET WmblykPos)
							fcmp flVal, f(0.2)
							.IF (!Carry?)
								mov Wmblyk, WMBLYK_BLIND
								mov movSpd, 1
							.ENDIF
						.ENDIF
					.ENDIF
					.IF (Shilbrik)
						mov flVal, \
						vrv(Vector32DDistanceSqr,OFFSET CamPos,OFFSET ShilbrikPos)
						fcmp flVal, f(8)
						.IF (Carry?)
							mov flVal, vrv(Plr_FrustumDot, OFFSET ShilbrikPos)
							fcmp flVal, f(0.2)
							.IF (!Carry?)
								bpMEM32 ShilbrikPatience, f(-5)
								mov Shilbrik, SHILBRIK_ATTACK
								mov movSpd, 1
							.ENDIF
						.ENDIF
					.ENDIF
					
					.IF (movSpd)
						invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
					.ENDIF
					
					.IF (NetSock)
						mov NetSound, OFFSET SndCamera[4]
						invoke Vector32DCopy, ADDR NetSoundPos, ADDR CamPos
						invoke Net_FormSend, NET_SOUND, NetSock
					.ENDIF
				.ENDIF
				mov InputPowerup, FALSE
				ret
			.ELSEIF (PlrPowerup == MAZE_POWERUP_BARBARETKI)
				bpMEM32 PlrSpeedMul, f(2)
				fld PlrSpeedScaled
				fmul deltaTime
				fmul f(0.05)
				fsubr PlrPowerupDur
				fstp PlrPowerupDur
			.ELSEIF (PlrPowerup == MAZE_POWERUP_METHYLPHENIDATE)
				.IF !(FreezeTime)
				;.IF (FreezeTime)
				;	mov al, FALSE
				;.ELSE
				;	mov al, TRUE
				;.ENDIF
				invoke Plr_FreezeTime, TRUE, NetSock
				
				mov InputPowerup, FALSE
				.ENDIF
			.ENDIF
		.ENDIF
		
		plrControlPowerupSkip:
		
		.IF (PlrPowerup == MAZE_POWERUP_CAMERA) && (PlrPowerupVal)
			.IF (FXReadPixelsTest == FX_RP_BROKEN)
				.IF !(PlrPowerupVal)
					mov DrawWireframe, FALSE
				.ENDIF
			.ELSE
				.IF (DrawWireframe)
					mov DrawWireframe, FALSE
					;invoke FX_ScreenTexture, ADDR TexFlash
				.ENDIF
			.ENDIF
		.ENDIF
	.ENDIF
	ret
Plr_Control ENDP

Plr_ControlLook PROC EXPORT
	; Prepare look from generic axes
	fld InputAxes[20]
	fsub InputAxes[16]
	fmul delta2
	fmul SettingsControlsJoystickSpeed
	fadd InputLook.Y
	fstp InputLook.Y
	fld InputAxes[28]
	fsub InputAxes[24]
	fmul delta2
	fmul SettingsControlsJoystickSpeed
	fadd InputLook.X
	fstp InputLook.X
	
	; Look
	;.IF (FMain.MouseMode == BP_MOUSE_MODE_LOCKED)
		.IF (PlrMouseCool)
			dec PlrMouseCool
		.ELSE
			fld InputLook.Y
			.IF (SettingsControlsInvertY)
				fchs
			.ENDIF
			fadd CamRot.X
			fstp CamRot.X
			mov CamRot.X, rv(flClamp, CamRot.X, PIHalfN, PIHalf)
			
			fld InputLook.X
			fsubr CamRot.Y
			fstp CamRot.Y
			mov CamRot.Y, rv(flAngle, CamRot.Y)
		.ENDIF
	;.ENDIF
	ret
Plr_ControlLook ENDP

;   Returns in pax if the position should be culled.
Plr_Cull PROC EXPORT PosPtr:BPPtr
	LOCAL dist:REAL4
	
	mov dist, rv(Vector32DDistanceSqr, OFFSET CamPos, PosPtr)
	fcmp PosPtr, f(3)
	.IF (Carry?)
		mov pax, FALSE
	.ELSE
		mov dist, vrv(Plr_FrustumDot, PosPtr)
		fcmp dist, f(0.2)
		.IF (Carry?)
			mov pax, TRUE
		.ELSE
			mov pax, FALSE
		.ENDIF
	.ENDIF
	ret
Plr_Cull ENDP

Plr_DrawCompassMap PROC EXPORT Compass:BPBool, Map:BPBool
	LOCAL flVal:REAL4, v2Val:Vector2
	
	call glPushMatrix
	.IF (Map)
		call glPushMatrix
		invoke glScalef, f(0.5), f(1), f(0.5)
		invoke glRotatef, f(-90), f(1), 0, 0
		invoke glEnable, GL_ALPHA_TEST
		invoke glBindTexture, GL_TEXTURE_2D, TexMap
		invoke glCallList, MdlParticle
		
		invoke glDepthMask, GL_FALSE
		invoke glScalef, f(0.9), f(0.9), f(0.9)
		invoke glTranslatef, 0, 0, f(0.01)
		invoke glScale2fv, ADDR MazeMapSize
		invoke glEnable, GL_BLEND
		invoke glBlendFunc, GL_ZERO, GL_ONE_MINUS_SRC_COLOR
		invoke glBindTexture, GL_TEXTURE_2D, MazeLayoutTex
		invoke glCallList, MdlParticle
		invoke glDisable, GL_ALPHA_TEST
		
		; Draw player icon
		invoke glBindTexture, GL_TEXTURE_2D, 0
		fild MazeSize[0]
		fmul f(2)
		fdivr CamPosL.X
		fsub f(0.5)
		fchs
		fstp v2Val.X
		fild MazeSize[4]
		fmul f(2)
		fdivr CamPosL.Z
		fsub f(0.5)
		fstp v2Val.Y
		invoke glTranslatef, v2Val.X, v2Val.Y, 0
		invoke glScalef, f(0.05), f(0.05), f(0.05)
		invoke glRotatefr, CamRotL.Y, 0, 0, f(1)
		invoke glBegin, GL_TRIANGLES
		invoke glVertex2f, f(-0.3), f(-0.5)
		invoke glVertex2f, f(0.3), f(-0.5)
		invoke glVertex2f, f(0), f(0.5)
		call glEnd
		
		invoke glDisable, GL_BLEND
		invoke glDepthMask, GL_TRUE
		call glPopMatrix
		
		.IF (Compass)
			invoke glEnable, GL_BLEND
			invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
			;invoke glMaterialfv, GL_FRONT, GL_DIFFUSE, OFFSET clHalf
			invoke glColor4f, f(1), f(1), f(1), f(0.85)
		.ENDIF
		xor pax, pax
	.ELSE
		mov pax, TRUE
	.ENDIF
	
	.IF (Compass)
		.IF (pax)
			call glPushMatrix
			invoke glScalef, f(0.3), f(1), f(0.3)
			invoke glRotatef, f(-90), f(1), 0, 0
			invoke glEnable, GL_ALPHA_TEST
			invoke glBindTexture, GL_TEXTURE_2D, TexCompass
			invoke glCallList, MdlParticle
			invoke glDisable, GL_ALPHA_TEST
			call glPopMatrix
		.ENDIF
		invoke glRotatefr, PlrCompassRot, 0, f(1), 0
		invoke glBindTexture, GL_TEXTURE_2D, TexCompassWorld
		invoke glCallList, MdlCompassArrow
		.IF (Map)
			invoke glDisable, GL_BLEND
			;invoke glMaterialfv, GL_FRONT, GL_DIFFUSE, OFFSET clWhite
			invoke glColor4fv, ADDR clWhite
		.ENDIF
	.ENDIF
	call glPopMatrix
	ret
Plr_DrawCompassMap ENDP

Plr_DrawGlyphs PROC EXPORT
	LOCAL pos:Vector3, rot:REAL4
	
	xor pbx, pbx
	.WHILE (pbx < PlrGlyphsInMaze)
		.IF (pbx >= 7)
			.BREAK
		.ENDIF
		mov pax, pbx
		shl pax, 2
		mov ecx, PlrGlyphRot[pax]
		mov rot, ecx
		mov pcx, 3
		mul pcx
		invoke Vector3Copy, ADDR pos, ADDR PlrGlyphPos[pax]
		invoke glEnable, GL_BLEND
		invoke glDisable, GL_FOG
		invoke glDisable, GL_LIGHTING
		invoke glBlendFunc, GL_ONE, GL_ONE
		call glPushMatrix
		invoke glTranslate3fv, ADDR pos
		invoke glRotatefr, rot, 0, f(1), 0
		invoke glRotatef, f(-90), f(1), 0, 0
		invoke glScalef, f(0.4), f(0.8), f(1)
		
		mov pax, ((SIZEOF TexGlyph) shr 2)	; 7
		sub pax, PlrGlyphs
		sub pax, PlrGlyphsInMaze
		add pax, pbx
		invoke glBindTexture, GL_TEXTURE_2D, TexGlyph[pax*4]
		
		invoke glCallList, MdlParticle
		call glPopMatrix
		invoke glDisable, GL_BLEND
		invoke glEnable, GL_FOG
		invoke glEnable, GL_LIGHTING
		
		inc pbx
	.ENDW
	ret
Plr_DrawGlyphs ENDP

Plr_DrawIntro PROC EXPORT
	SWITCH PlrState
		CASE PLAYER_STATE_INTRO_CITY
			invoke glBindTexture, GL_TEXTURE_2D, TexRoof
			invoke glCallList, MdlCityConcrete
			invoke glBindTexture, GL_TEXTURE_2D, TexFacade
			invoke glCallList, MdlCityFacade
			invoke glBindTexture, GL_TEXTURE_2D, TexFloor
			invoke glCallList, MdlCityTerrain
		CASE PLAYER_STATE_INTRO_OUTSKIRTS
			invoke glBindTexture, GL_TEXTURE_2D, TexRoof
			invoke glCallList, MdlOutskirtsRoad
			invoke glBindTexture, GL_TEXTURE_2D, TexFloor
			invoke glCallList, MdlOutskirtsTerrain
			invoke glEnable, GL_ALPHA_TEST
			invoke glBindTexture, GL_TEXTURE_2D, TexTree
			invoke glCallList, MdlOutskirtsTrees
			invoke glDisable, GL_ALPHA_TEST
		CASE PLAYER_STATE_INTRO_WOODS
			invoke glBindTexture, GL_TEXTURE_2D, TexFloor
			invoke glCallList, MdlOutskirtsTerrain
			invoke glEnable, GL_ALPHA_TEST
			invoke glBindTexture, GL_TEXTURE_2D, TexTree
			invoke glCallList, MdlOutskirtsTrees
			invoke glDisable, GL_ALPHA_TEST
			invoke glBindTexture, GL_TEXTURE_2D, TexDoor
			invoke glCallList, MdlOutskirtsBunker
	ENDSW
	
	.IF (SettingsGraphicsParticles)
		.IF (PlrState == PLAYER_STATE_INTRO_CITY) \
		|| (PlrState == PLAYER_STATE_INTRO_OUTSKIRTS) \
		|| (PlrState == PLAYER_STATE_INTRO_WOODS)
			call Plr_DrawRain
		.ENDIF
	.ENDIF
	ret
Plr_DrawIntro ENDP

Plr_DrawRain PROC EXPORT
	invoke glEnable, GL_BLEND
	invoke glDepthMask, GL_FALSE
	invoke glDisable, GL_LIGHTING
	invoke glDisable, GL_CULL_FACE
	
	.IF (PlrRainBlood)
		invoke glColor4f, f(0.5), 0, 0, f(0.8)
	.ELSE
		invoke glColor4f, f(0.5), f(0.5), f(0.5), f(0.5)
	.ENDIF
	
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	invoke glBindTexture, GL_TEXTURE_2D, TexRaindrop
	call glPushMatrix
	invoke glScalef, f(1), f(6), f(1)
	;invoke glRotatef, f(180), 0, f(1), 0
	.IF (MazeState == MAZE_STATE_HEDGE)
		mov eax, CamRotL.X
		and eax, not FLT_NEG
		fcmp eax, PIQuarter
		.IF (!Carry?)
			mov ParticlesDotCull, FALSE
		.ENDIF
	.ENDIF
	invoke Particles_Draw, ADDR PlrPartRain
	call glPopMatrix
	
	.IF (MazeState == MAZE_STATE_HEDGE)
		mov ParticlesDotCull, TRUE
		invoke glBindTexture, GL_TEXTURE_2D, TexRainsplash
		invoke Particles_Draw, OFFSET PlrPartRainB
	.ENDIF
	
	invoke glDisable, GL_BLEND
	invoke glDepthMask, GL_TRUE
	invoke glEnable, GL_LIGHTING
	invoke glEnable, GL_CULL_FACE
	
	invoke glColor4fv, OFFSET clWhite
	ret
Plr_DrawRain ENDP

Plr_FreezeTime PROC EXPORT Freeze:BPBool, Sock:DWORD
	mbm FreezeTime, Freeze
	mov UIWhiteFade, UI_FADE_IN
	mov UIWhiteFadeVal, FLT_1
	invoke alSourcePlay, SndDistress
	
	.IF (NetSock) && (Sock)
		invoke Net_FormSend, NET_GAME_STATES, Sock
	.ENDIF
	ret
Plr_FreezeTime ENDP

;   Checks if a point is in the (2D) frustum of the player camera
Plr_FrustumDot PROC EXPORT Position:BPPtr
	LOCAL Dot:Vector3
	
	invoke Vector32DCopy, ADDR Dot, Position
	invoke Vector32DSub, ADDR Dot, ADDR CamPosL
	invoke Vector32DNormalize, ADDR Dot
	invoke Vector32DDot, ADDR Dot, ADDR PlrForward
	ret
Plr_FrustumDot ENDP

;   Mostly interpolation
Plr_LateProcess PROC EXPORT
	LOCAL flVal:REAL4, v3Val:Vector3
	
	fld deltaTime
	fmul CamRotSmooth
	fstp flVal
	
	.IF (CamAnimPlr.TrackPtr == OFFSET AnimCamWalk) && \
	!(SettingsMiscCameraBobbing)
		mov pax, OFFSET Vector3Zero
	.ELSE
		mov pax, OFFSET CamPosA
	.ENDIF
	invoke Vector3Copy, ADDR v3Val, pax
	invoke Vector3Add, ADDR v3Val, ADDR CamPos
	fld v3Val.Y
	fadd PlrHeightOffset
	fstp v3Val.Y
	.IF (SettingsMiscCameraBobbing)
		invoke Vector3Lerp, ADDR CamPosL, ADDR v3Val, delta10
	.ELSE
		invoke Vector3Copy, ADDR CamPosL, ADDR v3Val
	.ENDIF
	
	.IF (CamAnimPlr.TrackPtr == OFFSET AnimCamWalk) && \
	!(SettingsMiscCameraBobbing)
		mov pax, OFFSET Vector3Zero
	.ELSE
		mov pax, OFFSET CamRotA
	.ENDIF
	invoke Vector3Copy, ADDR v3Val, pax
	;invoke Vector3MulF, ADDR v3Val, f(16.0)
	invoke Vector3Add, ADDR v3Val, ADDR CamRot
	.IF (SettingsControlsMouseSmoothing)
		invoke Vector3LerpAngle, ADDR CamRotL, ADDR v3Val, flVal
	.ELSE
		invoke Vector3Copy, ADDR CamRotL, ADDR v3Val
	.ENDIF
	mov CamRotL.Y, rv(flAngle, CamRotL.Y)
	;invoke Vector3LerpAngle, ADDR CamRotL, ADDR v3Val, flVal
	
	.IF (PlrCanControl)
		mov flVal, rv(Vector32DDistance, OFFSET CamPos, OFFSET CamPosP)
		fld flVal
		fdiv deltaTime
		fst PlrSpeed
		fdiv PlrSpeedWalk
		fstp PlrSpeedScaled
	.ELSE
		mov PlrSpeed, 0
		mov PlrSpeedScaled, 0
	.ENDIF
	invoke Vector32DCopy, ADDR CamPosP, ADDR CamPos
	ret
Plr_LateProcess ENDP

Plr_PlaceGlyph PROC EXPORT PosPtr:BPPtr, Angle:REAL4, Sock:DWORD
	LOCAL v3Val:Vector3
	
	invoke SndSetPos, SndScribble, PosPtr
	invoke alSourcePlay, SndScribble
	
	vinvoke HDL_Alert, OFFSET CamPos, f(1)

	dec PlrGlyphs
			
	mov pax, PlrGlyphsInMaze
	mov pcx, 12
	mul pcx
	push pax
	invoke Vector32DCopy, ADDR PlrGlyphPos[pax], PosPtr
	pop pax
	fild PlrGlyphsInMaze
	fmul f(0.01)
	fadd f(0.02)
	fstp PlrGlyphPos[pax].Y
	
	mov pcx, PlrGlyphsInMaze
	shl pcx, 2
	bpMEM32 PlrGlyphRot[pcx], Angle
	
	inc PlrGlyphsInMaze
			
	.IF (PlrGlyphs)
		invoke IntToStr, StrCCGlyphs, PlrGlyphs, FALSE
		vinvoke UI_ShowSubtitles, StrCCGlyphs, UISubDur
	.ELSE
		invoke alSourcePlay, SndMistake
	.ENDIF
	
	.IF (NetSock) && (Sock)
		invoke Net_FormSend, NET_MAZE_ELEMENTS, Sock
	.ELSEIF (MazeState == MAZE_STATE_HEDGE)
		push pbx
		xor bl, bl
		
		mov eax, MazeSize[0]
		shr eax, 1
		dec eax
		mov ecx, MazeSize[8]
		dec ecx
		mov edx, MazeSize[12]
		dec edx
		.IF (MazePlrPos.X == eax) && (MazePlrPos.Y == 1) && !(MazeHedge & 001b)
			mov bl, 1
			or MazeHedge, 001b
		.ELSEIF (MazePlrPos.X == 1) && (MazePlrPos.Y == edx) && \
		!(MazeHedge & 010b)
			mov bl, 2
			or MazeHedge, 010b
		.ELSEIF (MazePlrPos.X == ecx) && (MazePlrPos.Y == edx) && \
		!(MazeHedge & 100b)
			mov bl, 3
			or MazeHedge, 100b
		.ENDIF
		
		.IF (bl)
			dec PlrGlyphsInMaze
			mov UIWhiteFade, UI_FADE_IN
			mov UIWhiteFadeVal, FLT_1
			invoke alSourcePlay, SndDistress
		.ENDIF
		
		mov al, MazeHedge
		and al, 00000111b
		.IF (al == 111b) && !(MazeHedge & 1000b)
			vinvoke UI_ShowSubtitles, StrCCKneel, UISubDur
		.ENDIF
		
		pop pbx
	.ENDIF
	ret
Plr_PlaceGlyph ENDP

Plr_ProcessState PROC EXPORT
	LOCAL flVal:REAL4, v3Val:Vector3
	
	mov PlrCollide, TRUE
	.IF (PlrState == PLAYER_STATE_ENTER)
		mov CamAnimPlr.Interpolation, BP_INTERPOLATE_CONSTANT
		invoke bpAnimPlay, ADDR CamAnimPlr, ADDR AnimCamEnter
		invoke bpProcessAnimPlayer, ADDR CamAnimPlr, 0
		mov CamAnimPlr.Interpolation, ANIM_INTERPOLATION
		
		bpMEM32 CamBaseFOV, f(75)
		
		.IF (NetSock)
			call Net_LeaderboardClear
			
			fild MazeEntranceCell
			fmul f(2)
			fadd f(0.3)
			fst v3Val.X
			fadd f(1.4)
			fstp v3Val.Y
			
			mov v3Val.X, rv(flRandRange, v3Val.X, v3Val.Y)
			mov v3Val.Z, rv(flRandRange, f(0.3), f(1.7))
			vinvoke Plr_Teleport, v3Val.X, v3Val.Z
		.ELSE
			fild MazeEntranceCell
			fmul f(2)
			fadd f(1)
			fstp CamPos.X
		.ENDIF
		
		invoke Vector3Set, ADDR CamRot, 0, 0, 0
		invoke Vector3Copy, ADDR v3Val, ADDR CamRotA
		invoke Vector3Add, ADDR v3Val, ADDR CamRot
		invoke Vector3Copy, ADDR CamRotL, ADDR v3Val
		
		invoke Vector2Set, ADDR CamPos.Y, CamHeight, f(1)
		invoke Vector3Copy, ADDR v3Val, ADDR CamPosA
		invoke Vector3Add, ADDR v3Val, ADDR CamPos
		invoke Vector3Copy, ADDR CamPosL, ADDR v3Val
		
		mov PlrCanControl, FALSE
		
		mov MazeDoorRot, 0
		
		mov UIFade, UI_FADE_IN
		mov UIFadeCallback, OFFSET plrEnterFade
		bpMEM32 UIFadeVal, f(1)
		
		mov PlrState, PLAYER_STATE_ETC
		
		; Random flavor text subtitles
		invoke nRand, 20
		.IF (pax < 7) && (pax != UISubLastRandom) && \
		(MazeState == MAZE_STATE_GAME)
			mov UISubLastRandom, pax
			vinvoke UI_ShowSubtitles, StrCCRandom1[pax*SIZEOF BPPtr], UISubDur
		.ENDIF
		
		.IF (MazeLayer == 3) && !(GameTips & GAME_TIP_PLACE_GLYPH)
			vinvoke UI_ShowSubtitles, StrCCPlaceGlyph, UISubDur
			or GameTips, GAME_TIP_PLACE_GLYPH
			vinvoke Settings_SaveEnum, OFFSET SettingsRegGameTips, \
			OFFSET GameTips, 1
		.ENDIF
		ret
	.ELSEIF (PlrState == PLAYER_STATE_EXIT)
		invoke bpAnimPlay, ADDR CamAnimPlr, ADDR AnimCamExit
		
		mov PlrCanControl, FALSE
		
		mov UIFade, UI_FADE_NONE
		
		mov PlrState, PLAYER_STATE_EXITING
		
		.IF (MazeElevator)
			invoke alSourcePlay, SndExit2
		.ELSE
			invoke alSourcePlay, SndExit
		.ENDIF
		ret
	.ELSEIF (PlrState == PLAYER_STATE_EXIT_END)
		invoke bpAnimPlay, ADDR CamAnimPlr, ADDR AnimCamExitEnd
		
		mov PlrCanControl, FALSE
		
		mov UIFade, UI_FADE_NONE
		
		mov PlrState, PLAYER_STATE_EXITING
		
		invoke SndSetPos, SndCheckpoint, ADDR MazeDoorPos
		invoke alSourcePlay, SndCheckpoint
		ret
	.ELSEIF (PlrState == PLAYER_STATE_EXITING)
		mov MazeDoorRot, rv(flLerp, MazeDoorRot, f(-100), delta2)
		invoke Vector3Lerp, ADDR CamPos, ADDR MazeDoorPos, delta2
		mov CamRot.X, rv(flLerp, CamRot.X, 0, delta2)
		mov CamRot.Y, rv(flLerpAngle, CamRot.Y, 0, delta2)
		.IF (CamAnimPlr.TrackPtr == OFFSET AnimCamExit)
			fcmp CamAnimPlr.Timer, f(40)
		.ELSEIF (CamAnimPlr.TrackPtr == OFFSET AnimCamExitEnd)
			.IF (rv(flInRange, CamAnimPlr.Timer, f(50), f(70)))
				.IF (rv(SndPlaying, SndExit2) != AL_PLAYING)
					invoke alSourcePlay, SndExit2
				.ENDIF
			.ENDIF
			fcmp CamAnimPlr.Timer, f(70)
		.ENDIF
		.IF ((!Carry?) || !(CamAnimPlr.TrackPtr)) && !(UIFade)
			mov UIFade, UI_FADE_OUT
			mov UIFadeCallback, OFFSET plrExitFade
			mov UIFadeVal, 0
		.ENDIF
	.ELSEIF (PlrState >= PLAYER_STATE_INTRO_DARK) \
	&& (PlrState <= PLAYER_STATE_INTRO_TEXT3)
		.IF (MazeState != MAZE_STATE_END)
			.IF !(PlrStateTimer)
				.IF (PlrState == PLAYER_STATE_INTRO_DARK)
					bpMEM32 CamBaseFOV, f(60)
					bpMEM32 PlrStateTimer, f(5)
					
					invoke Vector3Set, ADDR CamPos, 0, CamHeight, 0
					invoke Vector2Set, ADDR CamRot, f(-0.5), 0
					mov PlrCanControl, FALSE
					invoke glLightf, GL_LIGHT0, GL_CONSTANT_ATTENUATION, f(1)
					invoke glLightf, GL_LIGHT0, GL_LINEAR_ATTENUATION, 0
					
					bpMEM32 FogDensity, f(0.1)
					invoke alSourcePlay, SndIntro
				.ELSEIF (PlrState == PLAYER_STATE_INTRO_TEXT3)
					bpMEM32 PlrStateTimer, f(5)
				.ELSE
					bpMEM32 PlrStateTimer, f(4)
				.ENDIF
			.ENDIF
			SWITCH PlrState
				CASE PLAYER_STATE_INTRO_CITY
					fld deltaTime
					fmul f(0.1)
					fstp flVal
					mov CamRot.X, rv(flLerp, CamRot.X, f(-0.6), flVal)
					mov CamRot.Y, rv(flLerp, CamRot.Y, f(-0.1), deltaTime)
					
					mov FogDensity, rv(flLerp, FogDensity, f(0.5), flVal)
					
					fld1
					fadd PlrStateTimer
					fmul st, st
					fdivr f(20)
					fadd f(60)
					fstp CamBaseFOV
				CASE PLAYER_STATE_INTRO_TEXT1
					invoke Vector32DSet, ADDR CamPos, 0, f(4)
					invoke Vector32DCopy, ADDR CamPosL, ADDR CamPos
					invoke Vector2Set, ADDR CamRot, 0, 0
					invoke Vector2Copy, ADDR CamRotL, ADDR CamRot
				CASE PLAYER_STATE_INTRO_OUTSKIRTS, PLAYER_STATE_INTRO_WOODS
					bpMEM32 CamBaseFOV, f(60)
					bpMEM32 PlrSpeedScaled, f(3)
					fld deltaTime
					fmul f(8)
					fadd CamPos.Z
					fstp CamPos.Z
					
					mov FogDensity, rv(flLerp, FogDensity, f(0.1), deltaTime)
					
					.IF (PlrState == PLAYER_STATE_INTRO_WOODS)
						mov CamBaseFOV, rv(flLerp, CamBaseFOV, f(90), deltaTime)
					.ENDIF
				CASE PLAYER_STATE_INTRO_TEXT2
					invoke Vector32DSet, ADDR CamPos, 0, f(12)
					invoke Vector32DCopy, ADDR CamPosL, ADDR CamPos
					
					bpMEM32 FogDensity, f(0.5)
			ENDSW
			.IF (SettingsGraphicsParticles)
				mov PlrPartRain.Position.X, 0
				fld CamPos.Z
				;fchs
				fadd f(4)
				fstp PlrPartRain.Position.Z
				bpMEM32 PlrPartRain.Position.Y, CamPos.Y
				invoke Particles_Process, ADDR PlrPartRain, deltaTime
			.ENDIF
		.ENDIF
	.ELSEIF (PlrState == PLAYER_STATE_STRANGLE)
		mov PlrCanControl, FALSE
		mov CamAnimPlr.TrackPtr, 0
		
		mov CamRot.Y, vrv(Vector32DAngle, OFFSET CamPos, OFFSET WmblykPos)
		;bpMEM32 CamRot.X, WmblykStateVal
		fld WmblykStateVal
		fmul st, st
		fmul f(1.2)
		fstp CamRot.X
		.IF (WmblykStateVal & FLT_NEG)
			xor CamRot.X, FLT_NEG
		.ENDIF
		fld CamRot.X
		fsub f(0.2)
		fstp CamRot.X
		
		; Change cam height
		fld WmblykStateVal
		fsub f(0.5)
		fmul f(0.2)
		fabs
		fsubr CamHeight
		fstp CamPos.Y
		
		; Translate by forward
		fld WmblykStateVal
		fadd f(0.3)
		;fmul f(2)
		fstp flVal
		mov flVal, rv(flClamp, flVal, f(0.2), f(2))
		invoke Vector32DCopy, ADDR CamPosA, ADDR PlrForward
		invoke Vector32DMulF, ADDR CamPosA, flVal
		;invoke Vector32DCopy, ADDR CamPosA, ADDR v3Val
		;invoke Vector32DAdd, ADDR CamPosL, ADDR v3Val
		
		; Time limit
		fld deltaTime
		fmul f(0.1)
		fsubr PlrHealth
		fstp PlrHealth
		
		
		invoke Plr_Shake, f(0.003)
		
		vinvoke UI_ShowSubtitles, StrCCFightBack, f(0.1)
	.ELSEIF (PlrState == PLAYER_STATE_GETUP)
		fld PlrHealth
		fmul delta2
		fstp flVal
		
		invoke Vector3Copy, ADDR CamPosA, ADDR Vector3Zero
		
		mov CamRot.X, rv(flLerp, CamRot.X, 0, flVal)
		mov flVal, rv(flAbs, CamRot.X)
		fcmp flVal, f(0.1)
		.IF (Carry?)
			mov PlrCanControl, TRUE
			mov PlrState, PLAYER_STATE_GAME
			invoke bpAnimPlay, OFFSET CamAnimPlr, OFFSET AnimCamWalk
		.ENDIF
		
		mov CamPos.Y, rv(flLerp, CamPos.Y, CamHeight, deltaTime)
	.ELSEIF (PlrState == PLAYER_STATE_DYING) || (PlrState == PLAYER_STATE_DEAD)
		mov PlrCanControl, FALSE
		
		.IF (PlrState == PLAYER_STATE_DYING)
			mov CamPos.Y, rv(flLerp, CamPos.Y, 0, deltaTime)
			mov CamRot.X, rv(flLerp, CamRot.X, PIHalfN, deltaTime)
			mov UIFadeVal, vrv(flLerp, UIFadeVal, f(1.1), deltaTime)
			
			fcmp UIFadeDisp, f(1)
			.IF (!Carry?)
				.IF (NetSock)
					bpMEM32 PlrStateTimer, f(4)
				.ELSE
					vinvoke Settings_EraseSave, TRUE
					call Maze_Exit
				.ENDIF
				mov PlrState, PLAYER_STATE_DEAD
				invoke alSourcePlay, SndDeath
			.ENDIF
		.ELSE
			mov UIFadeVal, FLT_1
		.ENDIF
		
		; Fade sounds
		.IF (NetSock) || (PlrState == PLAYER_STATE_DYING)
			;invoke SndFade, ADDR SndHBD, 0, deltaTime
			;invoke SndFade, ADDR SndKubale, 0, deltaTime
			invoke SndFade, ADDR SndKubaleV, 0, deltaTime
			invoke SndFade, ADDR SndWmblykStrM, 0, deltaTime
			;invoke SndFade, ADDR SndWmblykB, 0, deltaTime
		.ENDIF
	.ELSEIF (PlrState == PLAYER_STATE_SPECTATE)
		mov PlrCollide, FALSE
		
		.IF (InputAction)
			inc NetSpectateID
			mov InputAction, 0
		.ENDIF
		.IF (InputConfirm)
			not NetSpectateFP
			mov InputConfirm, 0
		.ENDIF
		
		push pbx
		mov pbx, NetSpectateID
		shl pbx, NetPlayerShift
		mov pcx, pbx
		
		; If current choice is unsuitable
		.WHILE (NetPlayersV[pbx].PlrState >= PLAYER_STATE_SPECTATE) \
		|| (NetPlayers[pbx].PlayerID == -1)
			add pbx, SIZEOF NetPlayer
			.IF (pbx >= SIZEOF NetPlayers)
				xor pbx, pbx	; Loop from the start
			.ENDIF
			.IF (pbx == pcx)	; Came back to where we were
				.IF (NetPlayersV[pbx].PlrState >= PLAYER_STATE_SPECTATE) \
				|| (NetPlayers[pbx].PlayerID == -1)
					; Everyone dead
					mov PlrState, PLAYER_STATE_LIMBO
					mov UIFade, UI_FADE_OUT
					mov UIFadeCallback, OFFSET plrLeaderboard
				.ENDIF
				.BREAK
			.ENDIF
		.ENDW
		
		.IF !(UISubtitlesStr)
			vinvoke UI_ShowSubtitles, StrNetCCSwitch, f(0.1)
		.ENDIF
		
		.IF !(NetSpectateFP)
			call Plr_ControlLook
		.ENDIF
		
		shr pbx, NetPlayerShift
		mov NetSpectateID, pbx
		pop pbx
	.ELSEIF (PlrState == PLAYER_STATE_COMPLETED)
		.IF !(PlrStateTimer)
			mov MazeDoorRot, 0
			bpMEM32 PlrStateTimer, f(4)
		.ENDIF
	.ELSEIF (PlrState == PLAYER_STATE_LEADERBOARD_PREPARE)
		; Round over
		bpMEM32 PlrStateTimer, f(6)
		
		mov PlrState, PLAYER_STATE_LEADERBOARD
		
		.IF (NetHosting)
			; Set leaderboard alive player count
			xor pax, pax
			.WHILE (pax < SIZEOF NetLeaderboard)
				.IF (NetLeaderboard[pax] == -1)
					.BREAK
				.ENDIF
				inc pax
			.ENDW
			mov NetPlayersAlive, eax
			print str$(eax)
			print " alive players", 13, 10
			
			; Add remaining dead players to the leaderboard
			push pbx
			xor pbx, pbx
			.WHILE (pbx < NET_MAX_PLAYERS)
				mov pdx, pbx
				shl pdx, NetPlayerShift
				.IF (rv(Net_LeaderboardCheck, pbx) == -1) \
				&& (NetPlayers[pdx].PlayerID != -1)
					invoke Net_LeaderboardAppend, NetPlayers[pdx].PlayerID
				.ENDIF
				inc pbx
			.ENDW
			pop pbx
			
			invoke Net_FormSend, NET_LEADERBOARD, NetSock
		.ENDIF
	.ENDIF
	
	.IF (PlrStateTimer)
		fld PlrStateTimer
		fsub deltaTime
		fstp PlrStateTimer
		
		mov eax, PlrStateTimer
		.IF (eax & FLT_NEG)
			mov PlrStateTimer, 0
			.IF (PlrState >= PLAYER_STATE_INTRO_DARK) \
			&& (PlrState < PLAYER_STATE_INTRO_TEXT3)
				inc PlrState
			.ELSEIF (PlrState == PLAYER_STATE_INTRO_TEXT3)
				call GameStart
			.ELSEIF (PlrState == PLAYER_STATE_DYING) || \
			(PlrState == PLAYER_STATE_DEAD) || \
			(PlrState == PLAYER_STATE_COMPLETED)
				.IF (NetSock)
					.IF (PlrState != PLAYER_STATE_COMPLETED)
						call Plr_ResetLocal
					.ENDIF
					mov PlrState, PLAYER_STATE_SPECTATE
					mov UIFade, UI_FADE_IN
					mov UIFadeCallback, 0
					
					mov CamAnimPlr.TrackPtr, 0
					invoke Vector3Copy, ADDR CamPosA, ADDR Vector3Zero
					invoke Vector3Copy, ADDR CamRotA, ADDR Vector3Zero
					invoke Vector3Set, ADDR CamRot, PIQuarter, PIQuarter, 0
				.ENDIF
			.ELSEIF (PlrState == PLAYER_STATE_LEADERBOARD)
				.IF (NetHosting)
					.IF (NetPlayersAlive)
						invoke Net_FormSend, NET_MAZE_PROGRESS, 0
						
						call Plr_Progress
					.ELSE
						invoke Net_FormSend, NET_RESTART, 0
					.ENDIF
				.ENDIF
			.ENDIF
		.ENDIF
	.ENDIF
	ret
	
	plrEnterFade:
		invoke bpAnimPlay, ADDR CamAnimPlr, ADDR AnimCamWalk
		mov PlrCanControl, TRUE
		.IF (MazeState == MAZE_STATE_ASCEND)
			mov PlrState, PLAYER_STATE_ETC
		.ELSE
			mov PlrState, PLAYER_STATE_GAME
		.ENDIF
		mov UIFadeCallback, 0
		;   here's hoping I don't have to rewrite all these stupid labels and
		; retn won't introduce unnecessary epilogue
		retn
	plrExitFade:
		.IF (NetSock)
			invoke StrLength, StrNetFinished
			push pax
			invoke RtlMoveMemory, ADDR NetFinishStr, StrNetFinished, pax
			invoke Net_LeaderboardAppend, NetPlayerID
			mov flVal, pax
			shl pax, BPPtrShift
			add pax, OFFSET StrNet1st
			push pax
			invoke StrLength, BPPtr PTR [pax]
			pop pdx
			pop pcx
			add pcx, OFFSET NetFinishStr
			mov BYTE PTR [pcx], 32
			inc pcx
			invoke RtlMoveMemory, pcx, BPPtr PTR [pdx], pax
			
			mov pcx, flVal
			inc pcx	; 1-8
			mov pax, 2000
			xor pdx, pdx
			div pcx
			invoke Net_ScoreAdd, eax			
			
			; Check for alive players
			mov PlrState, PLAYER_STATE_LEADERBOARD_PREPARE
			mov pax, NetPlayerID
			shl pax, NetPlayerShift
			mov NetPlayersV[pax].PlrState, PLAYER_STATE_LEADERBOARD_PREPARE
			xor pax, pax
			.WHILE (pax < SIZEOF NetPlayers)
				.IF (NetPlayers[pax].PlayerID != -1) \
				&& (NetPlayersV[pax].PlrState < PLAYER_STATE_SPECTATE)
					; Alive player found, don't end round yet
					mov PlrState, PLAYER_STATE_COMPLETED
					invoke nRand, SIZEOF TexLoad/4
					shl pax, 2
					bpMEM32 UILoadTex, TexLoad[pax]
					.BREAK
				.ENDIF
				add pax, SIZEOF NetPlayer
			.ENDW
			mov PlrStateTimer, 0
			
			invoke Net_FormSend, NET_LEADERBOARD, NetSock
		.ELSE
			.IF (MazeLayer == 63)
				; Decide ending
				.IF (PlrGlyphs == 7)
					mov MazeState, MAZE_STATE_CROA
					mov PlrState, PLAYER_STATE_ETC
				.ELSE
					mov MazeState, MAZE_STATE_ASCEND
					mov PlrState, PLAYER_STATE_ENTER
				.ENDIF
				mov UIFade, UI_FADE_IN
				mov MazeCheck, 0
			.ELSE
				mov PlrState, PLAYER_STATE_ENTER
				call Maze_Progress
			.ENDIF
		.ENDIF
		mov UIFadeCallback, 0
		retn
	plrLeaderboard:
		.IF (NetPlayersAlive)
			invoke alSourcePlay, SndSurvive
		.ELSE
			invoke alSourcePlay, SndOver
		.ENDIF
		mov PlrState, PLAYER_STATE_LEADERBOARD_PREPARE
		mov PlrStateTimer, 0
		mov UIFadeCallback, 0
		retn
Plr_ProcessState ENDP

Plr_Progress PROC EXPORT
	mov PlrState, PLAYER_STATE_ENTER
	call Maze_Progress
	ret
Plr_Progress ENDP

Plr_Reset PROC EXPORT
	call Plr_ResetLocal
	
	mov PlrGlyphs, 7
	mov PlrHealth, FLT_1
	
	invoke glLightf, GL_LIGHT0, GL_CONSTANT_ATTENUATION, 0
	invoke glLightf, GL_LIGHT0, GL_LINEAR_ATTENUATION, f(0.5)
	invoke glLightf, GL_LIGHT0, GL_QUADRATIC_ATTENUATION, 0
	invoke glLightfv, GL_LIGHT0, GL_AMBIENT, ADDR clAmbient
	invoke glLightfv, GL_LIGHT0, GL_DIFFUSE, ADDR clWhite
	invoke Vector3Copy, ADDR CamLightPos, ADDR Vector3Zero
	invoke glLightModelfv, GL_LIGHT_MODEL_AMBIENT, ADDR clBlack
	ret
Plr_Reset ENDP

;   Reset just the local stuff (useful for multiplayer)
Plr_ResetLocal PROC EXPORT
	bpMEM32 CamBaseFOV, f(75)
	mov PlrItems, 0
	mov PlrPowerup, MAZE_POWERUP_NONE
	bpMEM32 CamRotSmooth, f(16)
	ret
Plr_ResetLocal ENDP

;   Shake screen (through CamRotL)
Plr_Shake PROC EXPORT Amplitude:REAL4
	LOCAL v3Val:Vector3
	.IF (deltaTime)
		fld deltaTime
		fsqrt
		fmul f(32)
		fmul Amplitude
		fstp Amplitude
		mov eax, Amplitude
		or eax, FLT_NEG
		push pax
		mov v3Val.X, rv(flRandRange, eax, Amplitude)
		pop pax
		push pax
		mov v3Val.Y, rv(flRandRange, eax, Amplitude)
		pop pax
		mov v3Val.Z, rv(flRandRange, eax, Amplitude)
		invoke Vector3Add, ADDR CamRotL, ADDR v3Val
	.ENDIF
	ret
Plr_Shake ENDP

Plr_Sledgehammer PROC EXPORT PosPtr:BPPtr
	vinvoke HDL_Alert, PosPtr, f(6)
	invoke SndSetPos, SndBreak, PosPtr
	invoke alSourcePlay, SndBreak
				
	.IF (SettingsGraphicsParticles)
		invoke Vector32DCopy, ADDR MazePartDust.Position, PosPtr
		invoke Vector32DCopy, ADDR MazePartDebris.Position, PosPtr
		invoke Particles_Spawn, ADDR MazePartDust, 32
		invoke Particles_Spawn, ADDR MazePartDebris, MazePartDebris.Count
	.ENDIF
	ret
Plr_Sledgehammer ENDP

Plr_Step PROC EXPORT HalfStep:BPBool
	LOCAL v2Val:Vector2
	mov al, HalfStep
	.IF (PlrPlayStep == al)
		not al
		mov PlrPlayStep, al
		
		invoke PlayRandomSnd, PlrStepPtr, 4
		push pax
		fld PlrSpeedScaled
		fmul st, st
		fmul PlrStepGain
		fstp v2Val.X
		invoke SndSetGain, pax, v2Val.X
		
		vinvoke HDL_Alert, OFFSET CamPos, v2Val.X
		.IF !(NetHosting)
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
		.ENDIF
		
		fld PlrStepPitch
		fsub f(0.1)
		fstp v2Val.X
		fld PlrStepPitch
		fadd f(0.1)
		fstp v2Val.Y
		invoke flRandRange, v2Val.X, v2Val.Y
		pop pcx
		invoke alSourcef, DWORD PTR [pcx], AL_PITCH, eax
	.ENDIF
	ret
Plr_Step ENDP

Plr_Teleport PROC EXPORT X:REAL4, Y:REAL4
	invoke Vector32DSet, ADDR CamPos, X, Y
	invoke Vector32DCopy, ADDR CamPosL, ADDR CamPos
	invoke Vector32DCopy, ADDR CamPosP, ADDR CamPos
	
	.IF (MazeCrevice == 2)
		mov MazeCrevice, 1
	.ENDIF
	ret
Plr_Teleport ENDP


Plr_Create PROC EXPORT
	mov CamAnimPlr.Position, OFFSET CamPosA	; Init player animator
	mov CamAnimPlr.Rotation, OFFSET CamRotA
	mov CamAnimPlr.TrackPtr, OFFSET AnimCamWalk
	
	
	mov PlrPartRain.Billboard, PARTICLE_BILLBOARD_Y
	mov PlrPartRain.Count, 360
	invoke Vector2Set, ADDR PlrPartRain.Distance, 0, f(5)
	mov PlrPartRain.Looping, TRUE
	mov PlrPartRain.VelocityAffects, PARTICLE_VELOCITY_POSITION
	invoke Vector2Set, ADDR PlrPartRain.Lifetime, f(0.4), f(0.8)
	mov PlrPartRain.Gravity, TRUE
	invoke Vector2Set, ADDR PlrPartRain.Scale, f(0.03), f(0.05)
	invoke Particles_Create, ADDR PlrPartRain
	
	mov PlrPartRainB.Billboard, PARTICLE_BILLBOARD_Y
	mov PlrPartRainB.Count, 64
	mov PlrPartRainB.Fade, PARTICLE_FADE_OUT
	;invoke Vector2Set, ADDR PlrPartRainB.Distance, 0, 0
	;mov PlrPartRainB.VelocityAffects, PARTICLE_VELOCITY_POSITION
	invoke Vector2Set, ADDR PlrPartRainB.Lifetime, f(0.2), f(0.3)
	mov PlrPartRainB.Gravity, TRUE
	invoke Vector2Set, ADDR PlrPartRainB.Scale, f(0.08), f(0.12)
	;invoke Vector2Set, ADDR PlrPartRainB.Velocity, f(0.1), f(0.2)
	;bpMEM32 PlrPartRainB.Position.Y, f(0.05)
	invoke Particles_Create, ADDR PlrPartRainB
	ret
Plr_Create ENDP

Plr_Draw PROC EXPORT
	LOCAL flVal:REAL4
	.IF (PlrGlyphsInMaze)
		call Plr_DrawGlyphs
	.ENDIF
	.IF (PlrItems & MAZE_ITEM_COMPASS) || (PlrItems & MAZE_ITEM_MAP)
		.IF (Maze) && (PlrState == PLAYER_STATE_GAME)
			fcmp CamRot.X, f(0.4)
			.IF (!Carry?)
				call glPushMatrix
				fld CamPosL.Y
				fsub f(0.4)
				fstp flVal
				invoke glTranslatef, CamPosL.X, flVal, CamPosL.Z
				invoke glRotatefr, CamRot.Y, 0, f(1), 0
				invoke glDisable, GL_DEPTH_TEST
				invoke glDisable, GL_LIGHTING
				mov al, PlrItems
				mov cl, al
				and cl, MAZE_ITEM_COMPASS
				and al, MAZE_ITEM_MAP
				invoke Plr_DrawCompassMap, cl, al
				invoke glEnable, GL_DEPTH_TEST
				invoke glEnable, GL_LIGHTING
				call glPopMatrix
			.ENDIF
		.ENDIF
	.ENDIF
	.IF (PlrState >= PLAYER_STATE_INTRO_DARK) \
	&& (PlrState <= PLAYER_STATE_INTRO_TEXT3)
		call Plr_DrawIntro
	.ENDIF
	ret
Plr_Draw ENDP

Plr_Process PROC EXPORT
	LOCAL flVal:REAL4
	
	invoke Vector3Copy, ADDR CamPosI, ADDR CamPos
	invoke Vector3RoundInt, ADDR CamPosI
	
	; Get forward & right
	call Plr_CalculateAxes
	
	; Move & rotate
	.IF (PlrCanControl) && (UIState == UI_STATE_GAME)
		call Plr_Control
	.ENDIF
	
	.IF (PlrPowerup)
		.IF (PlrPowerup == MAZE_POWERUP_SLEDGEHAMMER) && (PlrPowerupVal)
			fld deltaTime
			fmul f(0.1)
			fsubr PlrPowerupVal
			fstp PlrPowerupVal
			invoke Plr_Shake, PlrPowerupVal
			
			.IF (PlrPowerupVal & FLT_NEG)
				mov PlrPowerupVal, 0
			.ENDIF
		.ELSEIF (PlrPowerup == MAZE_POWERUP_CAMERA) && (PlrPowerupVal)
			; Camera
			fld deltaTime
			fmul f(0.5)
			fsubr PlrPowerupVal
			fstp PlrPowerupVal
			
			.IF (PlrPowerupVal & FLT_NEG)
				mov PlrPowerupVal, 0
			.ENDIF
		.ELSEIF (PlrPowerup == MAZE_POWERUP_METHYLPHENIDATE) && (FreezeTime)
			fld deltaTime
			fmul f(0.09)
			fsubr PlrPowerupDur
			fstp PlrPowerupDur
		.ENDIF
		
		fcmp PlrPowerupDur
		.IF (Carry?) || (Zero?)
			mov PlrPowerupDur, 0
			
			.IF !(PlrPowerupVal)
				.IF (PlrPowerup == MAZE_POWERUP_METHYLPHENIDATE)
					invoke Plr_FreezeTime, FALSE, NetSock
				.ENDIF
				
				mov PlrPowerup, MAZE_POWERUP_NONE
			.ENDIF
		.ENDIF
	.ENDIF
	call Plr_ProcessState
	
	.IF (Maze) && (PlrState != PLAYER_STATE_TRAM)
		IFDEF MODE_DEBUG
		.IF !(Keys['C'])
		ENDIF
			invoke Maze_CollideLayout, ADDR CamPos, f(0.7), TRUE
		IFDEF MODE_DEBUG
		.ENDIF
		ENDIF
		.IF (PlrProcessCompass)
			.IF (MazeLocked == MAZE_LOCK_LOCKED) || \
			(MazeLocked == MAZE_LOCK_LOCKED_JAPE)
				mov pax, OFFSET MazeKeyPos
			.ELSE
				mov pax, OFFSET MazeDoorPos
			.ENDIF
			mov flVal, rv(Vector32DAngle, OFFSET CamPos, pax)
			fld flVal
			fsub CamRot.Y
			fstp flVal
			mov flVal, rv(flAngle, flVal)
			
			invoke DampedSpringAngle, ADDR PlrCompassVel, PlrCompassRot, \
			flVal, f(0.9), f(0.7), delta10
			fld PlrCompassVel
			fmul delta10
			fadd PlrCompassRot
			fstp PlrCompassRot
			mov PlrCompassRot, rv(flAngle, PlrCompassRot)
		.ENDIF
	.ENDIF
	
	; Animation (+ stepping sounds)
	invoke bpProcessAnimPlayer, ADDR CamAnimPlr, deltaTime
	.IF (CamAnimPlr.TrackPtr == OFFSET AnimCamWalk)
		.IF (al)	; Frame changed
			.IF (CamAnimPlr.FrameOffset >= 5 * SIZEOF BPAnimFramePRS)
				invoke Plr_Step, 255
			.ELSE
				invoke Plr_Step, 0
			.ENDIF
		.ENDIF
		
		.IF (PlrState == PLAYER_STATE_TRAM)
			mov CamAnimPlr.Speed, 0
		.ELSE
			fld PlrSpeedScaled
			fsqrt
			fmul f(1.5)
			fstp CamAnimPlr.Speed
		.ENDIF
	.ELSEIF (CamAnimPlr.TrackPtr == OFFSET AnimCamExit) && (InputPowerup)
		bpMEM32 CamAnimPlr.Speed, f(2)
		.IF (UIFade)
			fld UIFadeVal
			fadd deltaTime
			fstp UIFadeVal
		.ENDIF
	.ELSE
		bpMEM32 CamAnimPlr.Speed, f(1)
	.ENDIF
	
	; Sound stuff
	invoke alListenerfv, AL_POSITION, ADDR CamPosL
	invoke alListenerfv, AL_ORIENTATION, ADDR PlrForward
	
	; Health restore
	.IF (PlrState != PLAYER_STATE_STRANGLE) && \
	(MazeState != MAZE_STATE_WASTELAND)
		fcmp PlrHeal, f(1)
		.IF (Carry?)
			fld deltaTime
			fmul f(0.1)
			fadd PlrHeal
			fstp PlrHeal
		.ELSE
			mov PlrHeal, FLT_1
		.ENDIF
		
		fcmp PlrHealth, f(1)
		.IF (Carry?)
			fld deltaTime
			fmul f(0.2)
			fmul PlrHeal
			fadd PlrHealth
			fstp PlrHealth
		.ELSE
			mov PlrHealth, FLT_1
		.ENDIF
	.ENDIF
	
	; Health affect FOV
	fld PlrHealth
	fmul f(5)
	fadd CamBaseFOV
	fstp CamFOV
	
	; Health affect afterimage
	.IF (Maze && MazeState == MAZE_STATE_WBBK) || \
	(MazeState == MAZE_STATE_CROA) || ((PlrState >= PLAYER_STATE_INTRO_CITY) &&\
	(PlrState <= PLAYER_STATE_INTRO_WOODS))
		mov pax, FXAfterimageEndFull
		.IF (!FXAfterimageHighFPS)
			sub pax, SIZEOF BPPtr*4
		.ENDIF
		mov FXAfterimageEnd, pax
	.ELSE
		fld PlrHealth
		.IF (FXAfterimageHighFPS)
			fmul f(6)
		.ELSE
			fmul f(4)
		.ENDIF
		fistp flVal
		mov eax, flVal
		shl pax, BPPtrShift
		mov pcx, FXAfterimageEndFull
		sub pcx, pax
		add pcx, SIZEOF BPPtr
		.IF (!FXAfterimageHighFPS)
			sub pcx, SIZEOF BPPtr*4
		.ENDIF
		mov FXAfterimageEnd, pcx
	.ENDIF
	
	; Health check (one hundred dollar (because US haha get it))
	; who the fuck wrote this comment up there what
	.IF (PlrState != PLAYER_STATE_DYING) && (PlrState != PLAYER_STATE_DEAD)
		mov eax, PlrHealth
		.IF (eax & FLT_NEG)
			mov PlrState, PLAYER_STATE_DYING
			mov PlrHealth, 0
		.ENDIF
	.ENDIF
	
	.IF (PlrItems & MAZE_ITEM_COMPASS)
		mov PlrProcessCompass, TRUE
	.ELSE
		mov PlrProcessCompass, FALSE
	.ENDIF
	ret
Plr_Process ENDP
