ENUM	WMBLYK_NONE, \
		WMBLYK_STILL, \
		WMBLYK_STILL_SCARE, \
		WMBLYK_JUMPSCARE, \
		WMBLYK_STEALTH_WAIT, \
		WMBLYK_STEALTH_APPEAR, \
		WMBLYK_WALK, \
		WMBLYK_STRANGLE, \
		WMBLYK_DEAD, \
		WMBLYK_BLIND, \
		WMBLYK_FROZEN, \
		WMBLYK_TRAM

.DATA
Wmblyk			BPEnum WMBLYK_NONE
WmblykAnimPlr	BPAnimPlayer <>
WmblykCell		BPPtr (-1)
WmblykCellPos	Vector3 <>
WmblykFace		DWORD 0
WmblykHeadRot	Vector2 <>
WmblykPos		Vector3 <>
WmblykRot		REAL4 0.0	; Wmblyk rotation
WmblykStateVal	REAL4 0.0
WmblykSpeed		REAL4 3.8

.DATA?
WmblykStrPlr	DWORD ?

.DATA?

.CODE
Wmblyk_Spawn PROC EXPORT State:BPEnum
	IFDEF MODE_DEBUG
	.IF (State != WMBLYK_NONE)
		print "Spawned Wmblyk: "
	.ENDIF
	ENDIF
	
	bpMEM32 WmblykFace, TexWmblykNeutral
	
	.IF (State == WMBLYK_NONE)
		invoke alSourceStop, SndWmblykB
		invoke alSourceStop, SndWmblykSpin
		invoke alSourceStop, SndWmblykStrM
	.ELSEIF (State == WMBLYK_STILL)
		mov WmblykStateVal, FLT_1
		invoke Maze_GetRandomPos, ADDR WmblykPos, FALSE
		
		bpMEM32 WmblykCellPos.X, f(20)
		
		print "still, at "
		Vector32DPrint WmblykPos
	.ELSEIF (State == WMBLYK_STEALTH_WAIT)
		mov WmblykStateVal, rv(flRandRange, f(5), f(20))
		mov WmblykCellPos.X, FLT_1
		
		print "stealthy", 13, 10
	.ELSEIF (State == WMBLYK_WALK)
		mov WmblykCell, -1
		invoke Maze_GetRandomPos, ADDR WmblykPos, FALSE
		mov WmblykStateVal, rv(intRandRange, -2, 2)
		fild WmblykStateVal
		fmul PIHalf
		fstp WmblykStateVal
		
		mov WmblykAnimPlr.Interpolation, BP_INTERPOLATE_CONSTANT
		invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykWalk
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, 0
		.IF (SettingsGraphicsInterpolation)
			mov WmblykAnimPlr.Interpolation, ANIM_INTERPOLATION
		.ENDIF
		
		invoke alSourcePlay, SndWmblykB
		invoke alSourcef, SndWmblykB, AL_PITCH, f(1)
		
		print "walking, at "
		Vector32DPrint WmblykPos
	.ENDIF
	mbm Wmblyk, State
	ret
Wmblyk_Spawn ENDP


Wmblyk_Create PROC EXPORT
	mov WmblykAnimPlr.FrameType, BPA_FRAME_VERTEX	; Init animator
	mov WmblykAnimPlr.Mesh, OFFSET MeshWmblyk
	mov WmblykAnimPlr.MeshUseNormals, FALSE
	ret
Wmblyk_Create ENDP

Wmblyk_Draw PROC EXPORT
	LOCAL flVal:REAL4
	
	.IF (Wmblyk != WMBLYK_JUMPSCARE) && (Wmblyk != WMBLYK_STEALTH_WAIT)
		invoke glDisable, GL_FOG
		invoke glDisable, GL_LIGHTING
		
		invoke glBindTexture, GL_TEXTURE_2D, WmblykFace
		call glPushMatrix
		invoke glTranslate3fv, ADDR WmblykPos
		invoke glRotatefr, WmblykRot, 0, f(1), 0
		.IF (Wmblyk == WMBLYK_STILL) || (Wmblyk == WMBLYK_STILL_SCARE) \
		|| (Wmblyk == WMBLYK_STEALTH_APPEAR)
			.IF (Wmblyk == WMBLYK_STEALTH_APPEAR)
				invoke glEnable, GL_BLEND
				invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
				invoke glColor4f, f(1), f(1), f(1), WmblykStateVal
			.ENDIF
			
			
			.IF (DrawWireframe)
				invoke glColor3fv, ADDR clRed
			.ENDIF
			.IF (Wmblyk == WMBLYK_STILL_SCARE)
				invoke glCallList, MdlWmblykBodyG
			.ELSE
				invoke glCallList, MdlWmblykBody
			.ENDIF
			
			.IF (Wmblyk == WMBLYK_STILL)
				.IF (WmblykStateVal & FLT_NEG) && !(DrawWireframe)
					invoke glColor4fv, ADDR clBlack
				.ENDIF
			.ENDIF
			
			call glPushMatrix
			invoke glTranslatef, 0, f(1.56), 0
			invoke glRotate2fvr, ADDR WmblykHeadRot
			
			invoke glCallList, MdlWmblykHead
			call glPopMatrix
			.IF (Wmblyk == WMBLYK_STEALTH_APPEAR)
				invoke glDisable, GL_BLEND
			.ENDIF
		.ELSEIF (Wmblyk >= WMBLYK_WALK)
			.IF (Wmblyk == WMBLYK_DEAD)
				invoke glColor4fv, ADDR clBlack
			.ELSEIF (Wmblyk == WMBLYK_BLIND)
				fld WmblykAnimPlr.Timer
				fistp flVal
				
				.IF (flVal)
					.IF (flVal < 43) || ((flVal > 73) && (flVal < 95)) || \
					(flVal == 58) || (flVal == 66)
						invoke glColor4fv, ADDR clBlack
					.ENDIF
				.ENDIF
			.ELSEIF (Wmblyk == WMBLYK_FROZEN)
				invoke flDistance, WmblykStateVal, f(3.6)
				fcmp eax, f(0.05)	; blink
				.IF (Carry?)
					invoke glColor4fv, ADDR clBlack
				.ELSE
					invoke flDistance, WmblykStateVal, f(3.4)
					fcmp eax, f(0.05)
					.IF (Carry?)
						invoke glColor4fv, ADDR clBlack
					.ENDIF
				.ENDIF
			.ELSEIF (Wmblyk == WMBLYK_TRAM)
				.IF (WmblykStateVal & FLT_NEG) && !(DrawWireframe)
					invoke glColor4fv, ADDR clBlack
				.ENDIF
			.ENDIF
			
			.IF (DrawWireframe)
				invoke glColor3fv, ADDR clRed
			.ENDIF
			invoke bpDrawMesh, ADDR MeshWmblyk
			.IF (Wmblyk == WMBLYK_FROZEN)
				fld f(2.5)
				fsub WmblykStateVal
				fmul f(0.5)
				fstp flVal
				mov flVal, rv(flClamp, flVal, 0, FLT_1)
				invoke glColor4f, FLT_1, FLT_1, FLT_1, flVal
				invoke glDisable, GL_DEPTH_TEST
				invoke glEnable, GL_BLEND
				invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
				invoke glBindTexture, GL_TEXTURE_2D, TexWmblykL
				invoke bpDrawMesh, ADDR MeshWmblyk
				invoke glEnable, GL_DEPTH_TEST
				invoke glDisable, GL_BLEND
			.ENDIF
		.ENDIF
		invoke glColor4fv, ADDR clWhite
		.IF (Wmblyk != WMBLYK_STEALTH_APPEAR) && (Wmblyk != WMBLYK_TRAM)
			; Draw shadow
			invoke glEnable, GL_BLEND
			invoke glDepthMask, GL_FALSE
			invoke glTranslatef, f(-1), f(0.01), f(-1)
			invoke glBlendFunc, GL_DST_COLOR, GL_ZERO
			invoke glBindTexture, GL_TEXTURE_2D, TexShadow
			invoke glCallList, MdlPlane
			invoke glDisable, GL_BLEND
			invoke glDepthMask, GL_TRUE
		.ENDIF
		
		call glPopMatrix
		
		invoke glEnable, GL_FOG
		invoke glEnable, GL_LIGHTING
	.ENDIF
	ret
Wmblyk_Draw ENDP

Wmblyk_Process PROC EXPORT
	LOCAL flVal:REAL4, v3Val:Vector3, ways:BYTE
	LOCAL cellFwd:BPPtr, cellLeft:BPPtr, cellRight:BPPtr
	LOCAL plrPosPtr:BPPtr
	wmblykRotateHead MACRO
		mov flVal, rv(Vector32DDistanceSqr, plrPosPtr, OFFSET WmblykPos)
		
		fld flVal
		fadd f(2)
		fdivr f(1)
		fmul PIHalfN
		
		mov pax, plrPosPtr
		fld CamHeight
		fsub REAL4 PTR [pax+4]
		fmul f(0.6)
		fsubr
		fstp WmblykHeadRot.X
		
		fld WmblykHeadRot.Y
		fsub WmblykRot
		fstp WmblykHeadRot.Y
	ENDM
	wmblykSpawnBehind MACRO
		invoke Vector32DCopy, ADDR WmblykPos, ADDR PlrForward
		invoke Vector32DMulF, ADDR WmblykPos, f(-0.75)
		invoke Vector32DAdd, ADDR WmblykPos, ADDR CamPos
	ENDM
		
	mov flVal, 0
	.IF (Wmblyk == WMBLYK_STILL) || (Wmblyk == WMBLYK_STILL_SCARE)
		; StateVal is blink timer (< 0 - blink)
		; WmblykCellPos is waiting boredom timer
		mov plrPosPtr, rv(GetPlrNearPos, OFFSET WmblykPos)
		
		invoke Vector32DAngle, ADDR WmblykPos, plrPosPtr
		mov WmblykHeadRot.Y, eax
		.IF (Wmblyk == WMBLYK_STILL)
			mov ecx, delta2
		.ELSE
			mov ecx, delta20
		.ENDIF
		mov WmblykRot, rv(flLerpAngle, WmblykRot, eax, ecx)
		
		fld WmblykStateVal
		fsub deltaTime
		fstp WmblykStateVal
		fcmp WmblykStateVal, f(-0.1)
		.IF (Carry?)
			; Tired of waiting
			.IF (WmblykCellPos.X & FLT_NEG) && !(NetSock)
				fcmp WmblykCellPos.X, f(-10.0)
				.IF (Carry?)
					Vector32DPush WmblykPos
					invoke Wmblyk_Spawn, WMBLYK_WALK
					Vector32DPop WmblykPos
					ret
				.ELSE
					fcmp WmblykCellPos.X, f(-6.0)
					.IF (Carry?)
						.IF (GameComplete & GAME_COMPLETE_SPLASH)
							mov eax, TexWmblykL
						.ELSE
							mov eax, TexWmblykWait[8]
						.ENDIF
						mov WmblykFace, eax
					.ELSE
						.IF (GameComplete & GAME_COMPLETE_SPLASH)
							mov eax, TexWmblykStr[16]
						.ELSE
							invoke nRand, 2
							mov eax, TexWmblykWait[pax*4]
						.ENDIF
						mov WmblykFace, eax
					.ENDIF
				.ENDIF
			.ENDIF
			mov WmblykStateVal, rv(flRandRange, f(0.4), f(5))
		.ENDIF
		
		fld WmblykCellPos.X
		fsub deltaTime
		fstp WmblykCellPos.X
		
		.IF (InputMovement.X) || (InputMovement.Y) || (InputLook.X) \
		|| (InputLook.Y) || (InputCrouch)
			.IF (WmblykCellPos.X & FLT_NEG)
				mov WmblykStateVal, 0
				bpMEM32 WmblykFace, TexWmblykNeutral
			.ENDIF
			mov WmblykCellPos.X, rv(flRandRange, f(10), f(20))
		.ENDIF
		
		wmblykRotateHead
				
		fcmp flVal, f(0.1)
		.IF (Carry?)
			; Set based on distance
			mov flVal, rv(Vector32DDistanceSqr, OFFSET CamPosL,OFFSET WmblykPos)
			fld flVal
			fsub f(0.1)
			fsubr f(1)
			fstp flVal
			mov flVal, rv(flClamp, flVal, 0, f(1))
			mov WmblykStateVal, eax
			invoke SndSetGain, ADDR SndWmblyk, eax
			print real4$(flVal), 13, 10
			invoke alSourcePlay, SndWmblyk
			fld flVal
			fmul f(0.5)
			fsubr f(1)
			fmul PlrHealth
			fstp PlrHealth
			
			mov Wmblyk, WMBLYK_JUMPSCARE
			
			; Scare Virdya
			.IF (Virdya)
				vinvoke Virdya_Scare, OFFSET WmblykPos, TRUE
			.ENDIF
			
			;vinvoke HDL_Alert, OFFSET WmblykPos, f(10)
		.ELSE
			fcmp flVal, f(0.65)
			.IF (Carry?)
				mov Wmblyk, WMBLYK_STILL_SCARE
				fld deltaTime
				fmul f(6)
				fstp flVal
				
				invoke Vector32DMoveEach, ADDR WmblykPos, plrPosPtr, flVal
			.ELSE
				mov Wmblyk, WMBLYK_STILL
			.ENDIF
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_JUMPSCARE)
		; StateVal is jumpscare alpha and shake amount
		mov WmblykStateVal, rv(flLerp, WmblykStateVal, f(-0.1), deltaTime)
		fld WmblykStateVal
		fmul st, st
		fmul f(0.2)
		fstp flVal
		
		invoke Plr_Shake, flVal
		
		mov eax, WmblykStateVal
		.IF (eax & FLT_NEG)
			invoke nRand, 2
			.IF (al)
				mov Wmblyk, WMBLYK_NONE
			.ELSE
				invoke Wmblyk_Spawn, WMBLYK_STEALTH_WAIT
			.ENDIF
			mov WmblykStateVal, 0
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_STEALTH_WAIT)
		; StateVal is timer to appear
		fld WmblykStateVal
		fsub deltaTime
		fstp WmblykStateVal
		
		fcmp CamRotL.X, f(0.6)
		.IF (Carry?)
			mov eax, WmblykStateVal
			.IF (eax & FLT_NEG)
				wmblykSpawnBehind
				
				mov WmblykStateVal, FLT_1
				mov Wmblyk, WMBLYK_STEALTH_APPEAR
				
				print "Wmblyk appeared", 13, 10
			.ENDIF
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_STEALTH_APPEAR)
		; StateVal is Wmblyk alpha (< 1.0 triggers fade)
		mov WmblykRot, rv(Vector32DAngle, OFFSET WmblykPos, OFFSET CamPosL)
		mov WmblykHeadRot.Y, eax
		
		mov plrPosPtr, OFFSET CamPosL
		
		wmblykRotateHead
		
		.IF (WmblykStateVal == FLT_1)
			fcmp flVal, f(1.2)
			.IF (!Carry?)
				wmblykSpawnBehind
			.ELSE
				fcmp flVal, f(0.4)
				.IF (Carry?)
					wmblykSpawnBehind
				.ENDIF
			.ENDIF
			mov flVal, rv(Plr_FrustumDot, ADDR WmblykPos)
			fcmp flVal, f(0.3)
			.IF (!Carry?)
				bpMEM32 WmblykStateVal, f(0.96)
			.ENDIF
			fcmp CamRotL.X, f(0.6)
			.IF (!Carry?)
				bpMEM32 WmblykStateVal, f(0.96)
			.ENDIF
		.ELSE
			fld deltaTime
			fmul f(5)
			fstp flVal
			mov WmblykStateVal, rv(flLerp, WmblykStateVal, f(-0.1), flVal)
			
			mov eax, WmblykStateVal
			.IF (eax & FLT_NEG)
				invoke Wmblyk_Spawn, WMBLYK_STEALTH_WAIT
			.ENDIF
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_WALK)
		bpMEM32 WmblykFace, TexWmblykNeutral
		
		; StateVal is functional rotation
		mov WmblykStateVal, rv(flAngle, WmblykStateVal)
		mov WmblykRot, rv(flLerpAngle, WmblykRot, WmblykStateVal, delta10)
		mov WmblykRot, rv(flAngle, WmblykRot)	; ?
		
		invoke SndSetPos, SndWmblykB, ADDR WmblykPos
		
		fld deltaTime
		fmul WmblykSpeed
		fstp v3Val.Y	; Y unused, keep delta speed here
		
		fld WmblykStateVal
		fsincos
		fist v3Val.Z
		fmul v3Val.Y
		fadd WmblykPos.Z
		fstp WmblykPos.Z
		fist v3Val.X
		fmul v3Val.Y
		fadd WmblykPos.X
		fstp WmblykPos.X	
		
		; Crevice crawl
		.IF (MazeCrevice)
			mov flVal, \
			rv(Vector32DDistanceSqr, OFFSET WmblykPos, OFFSET MazeCrevicePos)
			fcmp flVal, f(4)
			.IF (Carry?)
				.IF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykCrawl)
					invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykCrawl
				.ENDIF
			.ELSE
				.IF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykWalk)
					vinvoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykWalk
				.ENDIF
			.ENDIF
		.ELSEIF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykWalk)
			vinvoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykWalk
		.ENDIF
		
		.IF (EBD)
			mov flVal, rv(Vector32DDistanceSqr, OFFSET WmblykPos, OFFSET EBDPos)
			fcmp flVal, f(0.4)
			.IF (Carry?)
				.IF (rv(SndPlaying, SndWmblykSpin) != AL_PLAYING)
					invoke alSourcePlay, SndWmblykSpin
				.ENDIF
				invoke SndSetPos, SndWmblykSpin, ADDR WmblykPos
				mov WmblykRot, rv(flRandRange, PIN, PI)
				fld EBDAnim
				fadd delta2
				fstp EBDAnim
			.ELSE
				.IF (rv(SndPlaying, SndWmblykSpin) == AL_PLAYING)
					invoke alSourcePause, SndWmblykSpin
				.ENDIF
			.ENDIF
		.ENDIF
			
		invoke Maze_GetCellOffsetF, WmblykPos.X, WmblykPos.Z
		push pax
		sal ecx, 1
		inc ecx
		sal edx, 1
		inc edx
		mov WmblykCellPos.X, ecx
		mov WmblykCellPos.Z, edx
		invoke Vector32DF, ADDR WmblykCellPos
		; Line him up with the center of the cell
		.IF (DWORD PTR v3Val.X)	; upon horizontal movement
			mov WmblykPos.Z, rv(flMove, WmblykPos.Z, WmblykCellPos.Z, v3Val.Y)
		.ELSE	; upon vertical movement
			mov WmblykPos.X, rv(flMove, WmblykPos.X, WmblykCellPos.X, v3Val.Y)
		.ENDIF
		pop pax
		.IF (pax != WmblykCell)
			push pax
			
			mov flVal, \
			rv(Vector32DDistanceSqr, OFFSET WmblykPos, ADDR WmblykCellPos)
			fcmp flVal, v3Val.Y
			.IF (Carry?)
				pop WmblykCell
				;invoke Vector32DCopy, ADDR WmblykPos, ADDR WmblykCellPos
				
				; Choose where to go
				invoke Vector32DRoundInt, ADDR WmblykCellPos
				sar WmblykCellPos.X, 1
				sar WmblykCellPos.Z, 1
				
				WMBLYK_FORWARD	EQU 001b
				WMBLYK_LEFT		EQU 010b
				WMBLYK_RIGHT	EQU 100b
				mov ways, 0
				; I hope you like-a spaghetti, special for you
				.IF (SDWORD PTR v3Val.X == 1)		; Going right
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_RIGHT, 0))
						or ways, WMBLYK_FORWARD
						mov cellFwd, pcx
					.ENDIF
					; right (down)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_DOWN, 0))
						or ways, WMBLYK_RIGHT
						mov cellRight, pcx
					.ENDIF
					; left (up)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_UP, 0))
						or ways, WMBLYK_LEFT
						mov cellLeft, pcx
					.ENDIF
				.ELSEIF (SDWORD PTR v3Val.Z == 1)	; Going down
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_DOWN, 0))
						or ways, WMBLYK_FORWARD
						mov cellFwd, pcx
					.ENDIF
					; right (left)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_LEFT, 0))
						or ways, WMBLYK_RIGHT
						mov cellRight, pcx
					.ENDIF
					; left (right)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_RIGHT, 0))
						or ways, WMBLYK_LEFT
						mov cellLeft, pcx
					.ENDIF
				.ELSEIF (SDWORD PTR v3Val.X == -1)	; Going left
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_LEFT, 0))
						or ways, WMBLYK_FORWARD
						mov cellFwd, pcx
					.ENDIF
					; right (up)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_UP, 0))
						or ways, WMBLYK_RIGHT
						mov cellRight, pcx
					.ENDIF
					; left (down)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_DOWN, 0))
						or ways, WMBLYK_LEFT
						mov cellLeft, pcx
					.ENDIF
				.ELSEIF (SDWORD PTR v3Val.Z == -1)	; Going up
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_UP, 0))
						or ways, WMBLYK_FORWARD
						mov cellFwd, pcx
					.ENDIF
					; right (right)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_RIGHT, 0))
						or ways, WMBLYK_RIGHT
						mov cellRight, pcx
					.ENDIF
					; LEFT!! (left, same)
					.IF (rv(Maze_CanPass, WmblykCellPos.X, WmblykCellPos.Z, MAZE_FREE_LEFT, 0))
						or ways, WMBLYK_LEFT
						mov cellLeft, pcx
					.ENDIF
				.ENDIF
				
				IFDEF MODE_DEBUG
				print "Wmblyk "
				.IF (ways & WMBLYK_FORWARD)
					print "can go forward, "
				.ENDIF
				.IF (ways & WMBLYK_LEFT)
					print "can go left, "
				.ENDIF
				.IF (ways & WMBLYK_RIGHT)
					print "can go right"
				.ENDIF
				.IF !(ways)
					print "can solely recede rearwards"
				.ENDIF
				print " ", 13, 10
				ENDIF
				
				.IF (ways > WMBLYK_FORWARD)
					.REPEAT
						invoke nRand, 3
						mov cl, al
						mov al, 1
						shl al, cl
						and al, ways
					.UNTIL (al)
					mov ways, al
				.ENDIF
				
				.IF (ways == WMBLYK_FORWARD)
					;bpMPM WmblykCell, cellFwd
				.ELSEIF (ways == WMBLYK_LEFT)
					;bpMPM WmblykCell, cellLeft
					fld WmblykStateVal
					fadd PIHalf
					fstp WmblykStateVal
				.ELSEIF (ways == WMBLYK_RIGHT)
					;bpMPM WmblykCell, cellRight
					fld WmblykStateVal
					fsub PIHalf
					fstp WmblykStateVal
				.ELSE
					fld WmblykStateVal
					fadd PI
					fstp WmblykStateVal
				.ENDIF
			.ELSE
				pop pax
			.ENDIF
		.ENDIF
		
		.IF (Kubale == KUBALE_ACTIVE)
			mov flVal,rv(Vector32DDistanceSqr,OFFSET WmblykPos,OFFSET KubalePos)
			fcmp flVal, f(0.8)
			.IF (Carry?)
				fld WmblykStateVal
				fadd PI
				fstp WmblykStateVal
				
				mov WmblykCell, -1
			.ENDIF
		.ENDIF
		
		; Scare Virdya
		.IF (Virdya)
			vinvoke Virdya_Scare, OFFSET WmblykPos, TRUE
		.ENDIF
		
		mov flVal, rv(Vector32DDistanceSqr, OFFSET WmblykPos, OFFSET CamPos)
		fcmp flVal, f(0.67)
		.IF (Carry?) && (PlrState == PLAYER_STATE_GAME) && \
		(WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykCrawl)
			mov PlrState, PLAYER_STATE_STRANGLE
			mov Wmblyk, WMBLYK_STRANGLE
			bpMEM32 WmblykAnimPlr.Timer, f(10)
					
			bpMPM UIDeadTipStr, StrTipWmblyk
						
			invoke alSourcePlay, SndWmblykStr
			invoke SndSetGain, ADDR SndWmblykStrM, 0
			invoke alSourcePlay, SndWmblykStrM
			
			bpMEM32 WmblykStrPlr, NetPlayerID
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
		.ENDIF
		
		mov WmblykAnimPlr.Speed, FLT_1
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, deltaTime
	.ELSEIF (Wmblyk == WMBLYK_STRANGLE)
		; StateVal is strangling state (-1.0 -- 1.0)
		; WmblykHeadRot is cooldown timer for StateVal to prevent anim stutter
		mov eax, NetPlayerID
		.IF (WmblykStrPlr == eax)
			mov plrPosPtr, OFFSET CamPos
		.ELSE
			mov eax, WmblykStrPlr
			shl pax, NetPlayerShift
			lea pax, NetPlayersVL[pax].Position
			mov plrPosPtr, pax
			
			; Collide
			invoke Collide_Distance, ADDR CamPos, ADDR WmblykPos, f(0.7), 0
		.ENDIF
		
		.IF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykStrangle) \
		&& (WmblykAnimPlr.TrackPtr)
			mov WmblykStateVal, 0
			invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykStrangle
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
		.ENDIF
		
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, deltaTime
	
		mov eax, WmblykHeadRot.X
		.IF (eax & FLT_NEG)
			fld deltaTime
			fmul f(0.2)
			fsubr WmblykStateVal
			fst WmblykStateVal
			fadd f(1)
			fmul f(20)
			fsub WmblykAnimPlr.Timer
			fmul f(0.5)
			fstp WmblykAnimPlr.Speed
		.ELSE
			fld WmblykHeadRot.X
			fsub deltaTime
			fstp WmblykHeadRot.X
		.ENDIF
		
		mov pax, WmblykStrPlr
		shl pax, NetPlayerShift
		.IF (PlrState == PLAYER_STATE_STRANGLE)
			mov WmblykRot, rv(Vector32DAngle, OFFSET WmblykPos, plrPosPtr)
			mov pax, plrPosPtr
			fld WmblykRot
			fsincos
			fsubr REAL4 PTR [pax+8]
			fstp WmblykPos.Z
			fsubr REAL4 PTR [pax]
			fstp WmblykPos.X
			
			.IF (InputAction)
				fild MazeLayer
				fsubr f(75)
				fmul f(0.002)
				fadd WmblykStateVal
				fstp WmblykStateVal
				mov InputAction, 0
				bpMEM32 WmblykHeadRot.X, f(0.1)
				
				invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
			.ENDIF
			
			invoke SndFade, ADDR SndWmblykStrM, f(1), deltaTime
		
			fcmp WmblykStateVal, f(-1)
			.IF (Carry?)
				mov ways, FALSE
				.IF (GameComplete) && !(NetSock)
					mov eax, PlrGlyphsInMaze
					add eax, PlrGlyphs
					.IF (eax == 7) && (PlrGlyphsInMaze)
						invoke Vector32DDistanceSqr, ADDR WmblykPos, \
						ADDR PlrGlyphPos[0]
						fcmp eax, f(2)
						.IF (Carry?)
							mov ways, TRUE
						.ENDIF
					.ENDIF
				.ENDIF
				.IF (ways)
					bpMEM32 CamRot.X, f(-0.9)
					bpMEM32 CamRotL.X, f(-0.9)
					call Plr_CalculateAxes
					invoke Vector32DAdd, ADDR CamPos, ADDR CamPosA
					invoke Vector32DCopy, ADDR CamPosA, ADDR PlrForward
					invoke Vector32DMulF, ADDR CamPosA, f(0.3)
					bpMEM32 CamPosA.Y, f(0.3)
					invoke Vector3Copy, ADDR CamPosL, ADDR CamPos
					invoke Vector3Add, ADDR CamPosL, ADDR CamPosA
					mov CamAnimPlr.TrackPtr, 0
					invoke SndSetPos, SndSplash, ADDR CamPosL
					invoke alSourcePlay, SndSplash
					invoke alSourceStop, SndWmblykStr
					invoke alSourceStop, SndWmblykStrM
					invoke alSourceStop, SndWmblykB
					mov pax, MazeAmb
					invoke alSourceStop, DWORD PTR [pax]
					mov PlrHealth, FLT_1
					mov PlrState, PLAYER_STATE_ETC
					mov UIFadeVal, 0
					mov Wmblyk, WMBLYK_FROZEN
					bpMEM32 WmblykFace, TexWmblykStr[16]
					bpMEM32 WmblykStateVal, f(4)
					ret
				.ELSE
					mov PlrState, PLAYER_STATE_DYING
					bpMEM32 WmblykStateVal, f(-1)
				.ENDIF
			.ELSE
				fcmp WmblykStateVal, f(1)
				.IF (!Carry?)
					mov PlrState, PLAYER_STATE_GETUP
					mov Wmblyk, WMBLYK_DEAD
					bpMEM32 WmblykStateVal, f(2)
					invoke Vector32DCopy, ADDR CamPos, ADDR CamPosL
					
					invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
				.ENDIF
			.ENDIF
		.ELSEIF (NetPlayersV[pax].PlrState == PLAYER_STATE_DEAD) && (NetSock) \
		&& (NetHosting)
			Vector32DPush WmblykPos
			invoke Wmblyk_Spawn, WMBLYK_WALK
			Vector32DPop WmblykPos
			
			;mov pax, plrPosPtr
			;invoke fpuSetRounding, FPU_ROUND_TRUNC
			;fld REAL4 PTR [pax]
			;fmul f(0.5)
			;frndint
			;fmul f(2)
			;fadd f(1)
			;fstp WmblykPos.X
			;fld REAL4 PTR [pax+8]
			;fmul f(0.5)
			;frndint
			;fmul f(2)
			;fadd f(1)
			;fstp WmblykPos.Z
			;invoke fpuSetRounding, FPU_ROUND_ROUND
			
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
			ret
		.ENDIF
					
		fld WmblykStateVal
		fadd f(0.9)
		fmul f(3.2)
		fistp flVal
		invoke intClamp, flVal, 0, (SIZEOF TexWmblykStr)/4-2
		bpMEM32 WmblykFace, TexWmblykStr[pax*4]
		
		; Scare Virdya
		.IF (Virdya)
			vinvoke Virdya_Scare, plrPosPtr, FALSE
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_DEAD)		
		.IF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykDead)
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
			invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykDead
			mov WmblykAnimPlr.Speed, FLT_1
			invoke alSourceStop, SndWmblykB
		.ENDIF
		
		invoke SndFade, ADDR SndWmblykStrM, 0, delta2
		
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, deltaTime
		
		mov flVal, rv(GetPlrNearDist, OFFSET WmblykPos)
		fcmp flVal, f(32)
		.IF (!Carry?)
			mov Wmblyk, WMBLYK_NONE
			invoke Net_FormSend, NET_MAZE_ENTITIES, NetSock
		.ENDIF
	
	.ELSEIF (Wmblyk == WMBLYK_BLIND)
		.IF (WmblykAnimPlr.TrackPtr != OFFSET AnimWmblykBlind)
			invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykBlind
			mov WmblykAnimPlr.Speed, FLT_1
		.ENDIF
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, deltaTime
		.IF !(WmblykAnimPlr.TrackPtr)
			mov Wmblyk, WMBLYK_WALK
		.ENDIF		
	.ELSEIF (Wmblyk == WMBLYK_FROZEN)
		Vector3Print CamPosA
		fld deltaTime
		fmul f(8)
		fstp flVal
		invoke Vector3Lerp, ADDR CamPosA, ADDR Vector3Zero, flVal
		
		fld WmblykStateVal
		fsub deltaTime
		fstp WmblykStateVal
		
		.IF (WmblykStateVal & FLT_NEG)
			mov UIDeadTipStr, OFFSET StrTipL
			mov UIFadeVal, FLT_1
			
			mov PlrHealth, 0
			mov PlrState, PLAYER_STATE_DYING
			
			or GameComplete, GAME_COMPLETE_SPLASH
			vinvoke Settings_SaveEnum, OFFSET SettingsRegComplete, \
			OFFSET GameComplete, 1
		.ENDIF
	.ELSEIF (Wmblyk == WMBLYK_TRAM)
		; WmblykStateVal is blinking, tram state is in MazeTramRode
		.IF (WmblykAnimPlr.TrackPtr == OFFSET AnimWmblykTramEnter)
			mov WmblykRot, rv(flLerpAngle, WmblykRot, MazeTramRot, delta10)
		.ELSE
			.IF !(MazeTramRode & MAZE_TRAM_RODE_WMBLYK)
				.IF (SettingsGraphicsInterpolation)
					mov WmblykAnimPlr.Interpolation, BP_INTERPOLATE_LINEAR
				.ENDIF
				invoke bpAnimPlay, ADDR WmblykAnimPlr, ADDR AnimWmblykTramEnter
				or MazeTramRode, MAZE_TRAM_RODE_WMBLYK
			.ENDIF
		.ENDIF
		
		fld MazeTramRot
		fsincos
		fmul f(2)
		fsubr MazeTramPos.X
		fstp WmblykPos.X
		fmul f(2)
		fadd MazeTramPos.Z
		fstp WmblykPos.Z
		
		.IF (WmblykAnimPlr.TrackPtr == OFFSET AnimWmblykTramExit)
			mov flVal, TRUE
		.ELSE
			mov flVal, FALSE
		.ENDIF
		invoke bpProcessAnimPlayer, ADDR WmblykAnimPlr, deltaTime
		.IF !(WmblykAnimPlr.TrackPtr)
			bpMEM32 WmblykRot, MazeTramRot
			.IF (flVal)
				mov WmblykRot, 0
				mov WmblykStateVal, 0
				mov Wmblyk, WMBLYK_WALK
			.ENDIF
		.ENDIF
		
		invoke SndSetPos, SndWmblykB, ADDR MazeTramPos
		
		; Bling
		fld WmblykStateVal
		fsub deltaTime
		fstp WmblykStateVal
		fcmp WmblykStateVal, f(-0.1)
		.IF (Carry?)
			mov WmblykStateVal, rv(flRandRange, f(0.4), f(3))
			.IF (rv(nRand, 3))
				mov eax, TexWmblykNeutral
			.ELSE
				mov eax, TexWmblykSide
			.ENDIF
			mov WmblykFace, eax
		.ENDIF
	.ENDIF
	
	.IF (Wmblyk != WMBLYK_TRAM)
		.IF (SettingsGraphicsInterpolation)
			mov WmblykAnimPlr.Interpolation, ANIM_INTERPOLATION
		.ENDIF
	.ENDIF
	ret
Wmblyk_Process ENDP
