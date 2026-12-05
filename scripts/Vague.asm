Vague	STRUCT
	Alpha		REAL4 0.6
	AnimPlr		BPAnimPlayer <>
	Distance	SDWORD 0	; Distance to camera*1000
	Mesh		BPMesh?
	Position	Vector3 <>
	Rotation	REAL4 ?
	GoTarget	Vector3 <>
	Timer		REAL4 0.0
Vague	ENDS

.CONST
VagueTimerMinMax	REAL4 6.0, 10.0

.DATA
; VAGUE_MAX in main
VAGUE_MAX_DIST	EQU 6

VagueCount		DWORD 0
Vagues			Vague VAGUE_MAX DUP (<>)

.CODE
Vague_Sort PROC EXPORT Left:BPPtr, Right:BPPtr
	LOCAL pivot:BPPtr, vag:Vague
	
	.IF (VagueCount > 1)
		bpMEM32 pivot, Vagues[0].Distance
		
		push pbx
		mov pbx, Left
		.WHILE (pbx <= Right)
			mov pax, Vagues[pbx].Distance
			.WHILE (pax < pivot)
				add pbx, SIZEOF Vague
				mov pax, Vagues[pbx].Distance
			.ENDW
			mov pax, Right
			mov pax, Vagues[pax].Distance
			.WHILE (pax > pivot)
				sub Right, SIZEOF Vague
				mov pax, Right
				mov pax, Vagues[pax].Distance
			.ENDW
			
			.IF (pbx <= Right)
				mov pax, Right
				invoke RtlMoveMemory, ADDR vag, ADDR Vagues[pax], SIZEOF Vague
				mov pax, Right
				invoke RtlMoveMemory, ADDR Vagues[pax], ADDR Vagues[pbx], SIZEOF Vague
				invoke RtlMoveMemory, ADDR Vagues[pbx], ADDR vag, SIZEOF Vague
				add pbx, SIZEOF Vague
				sub Right, SIZEOF Vague
			.ENDIF
		.ENDW
		pop pbx
		
		invoke Vague_Sort, 0, Right
		
		mov pax, VagueCount
		mov pcx, SIZEOF Vague
		mul pcx
		sub pax, SIZEOF Vague
		invoke Vague_Sort, Left, pax
	.ENDIF
	ret
Vague_Sort ENDP

Vague_Teleport PROC EXPORT VaguePtr:BPPtr
	LOCAL dist:REAL4, ang:REAL4

	print "Teleported Vague", 13, 10
	push pbx
	mov pbx, VaguePtr
	ASSUME pbx:PTR Vague
	mov [pbx].Timer, FLT_NEG
	
	mov dist, rv(flRandRange, f(%VAGUE_MAX_DIST/2), f(%VAGUE_MAX_DIST))
	;bpMEM32 dist, f(%VAGUE_MAX_DIST)
	mov ang, rv(flRandRange, PIN, PI)
	fld ang
	fsincos
	fmul dist
	fadd CamPosL.Z
	fstp [pbx].Position.Z
	fmul dist
	fadd CamPosL.X
	fstp [pbx].Position.X
	;mov [pbx].Position.Z, rv(flRandRange, f(-%VAGUE_MAX_DIST), f(%VAGUE_MAX_DIST))
	;invoke Vector32DAdd, ADDR [pbx].Position, ADDR CamPosL
	
	mov [pbx].Rotation, rv(flRandRange, PIN, PI)
	pop pbx
	ret
Vague_Teleport ENDP


Vague_Create PROC EXPORT
	xor pax, pax
	.WHILE (pax < SIZEOF Vagues)
		mov Vagues[pax].AnimPlr.FrameType, BPA_FRAME_VERTEX	; Init animator
		lea pcx, Vagues[pax].Mesh
		mov Vagues[pax].AnimPlr.Mesh, pcx
		mov Vagues[pax].AnimPlr.MeshUseNormals, TRUE
		; masm is fucking retarded and doesn't initialize nested structures?
		mov Vagues[pax].AnimPlr.FrameSize, 0
		mov Vagues[pax].AnimPlr.Speed, FLT_1
		
		add pax, SIZEOF Vague
	.ENDW
	ret
Vague_Create ENDP

Vague_Draw PROC EXPORT
	LOCAL v3Val:Vector3
	
	invoke glBindTexture, GL_TEXTURE_2D, TexVague
	invoke glDisable, GL_LIGHTING
	invoke glEnable, GL_BLEND
	invoke glBlendFunc, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA
	
	push pbx
	xor pbx, pbx
	.WHILE (pbx < SIZEOF Vagues)
		call glPushMatrix
		invoke glTranslate3fv, ADDR Vagues[pbx].Position
		invoke glRotatefr, Vagues[pbx].Rotation, 0, FLT_1, 0
		invoke glColor4f, f(0.3), f(0.3), f(0.3), Vagues[pbx].Alpha
		mov v3Val.X, rv(flRandRange, f(0.82), f(0.9))
		;mov v3Val.Y, rv(flRandRange, f(0.84), f(0.88))
		bpMEM32 v3Val.Y, f(0.86)
		mov v3Val.Z, rv(flRandRange, f(0.82), f(0.9))
		invoke glScale3fv, ADDR v3Val
		invoke bpDrawMesh, Vagues[pbx].AnimPlr.Mesh
		call glPopMatrix
		
		add pbx, SIZEOF Vague
	.ENDW
	invoke glEnable, GL_LIGHTING
	invoke glDisable, GL_BLEND
	invoke glColor4fv, ADDR clWhite
	pop pbx
	ret
Vague_Draw ENDP

Vague_Fixed PROC EXPORT
	LOCAL flVal:REAL4
	
	push pbx
	xor pbx, pbx
	.WHILE (pbx < SIZEOF Vagues)		
		mov flVal, rv(Vector32DDistanceSqr, ADDR Vagues[pbx].Position, ADDR Vagues[pbx].GoTarget)
		fcmp flVal, f(0.2)
		.IF (Carry?)
			.IF (Vagues[pbx].AnimPlr.TrackPtr != OFFSET AnimVagueIdle)
				invoke bpAnimPlay, ADDR Vagues[pbx].AnimPlr, OFFSET AnimVagueIdle
			.ENDIF
		.ELSE
			invoke Vector32DAngle, ADDR Vagues[pbx].Position, ADDR Vagues[pbx].GoTarget
			mov Vagues[pbx].Rotation, rv(flMoveAngle, Vagues[pbx].Rotation, eax, deltaFixed)
		
			fld Vagues[pbx].Rotation
			fsincos
			fmul deltaFixed
			fadd Vagues[pbx].Position.Z
			fstp Vagues[pbx].Position.Z
			fmul deltaFixed
			fadd Vagues[pbx].Position.X
			fstp Vagues[pbx].Position.X
			
			.IF (Vagues[pbx].AnimPlr.TrackPtr != OFFSET AnimVagueWalk)
				invoke bpAnimPlay, ADDR Vagues[pbx].AnimPlr, OFFSET AnimVagueWalk
			.ENDIF
		.ENDIF
		
		mov flVal, rv(Vector32DDistanceSqr, ADDR Vagues[pbx].Position, ADDR CamPosL)
		fcmp flVal, f(%(VAGUE_MAX_DIST * VAGUE_MAX_DIST))
		.IF (!Carry?)
			invoke Vague_Teleport, ADDR Vagues[pbx]
		.ENDIF
		
		fld flVal
		fmul f(100000)
		fistp Vagues[pbx].Distance
		
		fld flVal
		fsub f(0.5)
		fmul f(0.3)
		fstp flVal
		mov Vagues[pbx].Alpha, rv(flClamp, flVal, 0, f(0.6))
		.IF (Vagues[pbx].Alpha == 0)
			invoke Vague_Teleport, ADDR Vagues[pbx]
		.ENDIF
		
		fld Vagues[pbx].Timer
		fsub deltaFixed
		fstp Vagues[pbx].Timer
		.IF (Vagues[pbx].Timer & FLT_NEG)
			mov Vagues[pbx].Timer, rv(flRandRange, VagueTimerMinMax[0], VagueTimerMinMax[4])
			
			.IF (rv(nRand, 6))
				mov Vagues[pbx].GoTarget.X, rv(flRandRange, f(-8), f(8))
				mov Vagues[pbx].GoTarget.Z, rv(flRandRange, f(-8), f(8))
				invoke Vector32DAdd, ADDR Vagues[pbx].GoTarget, ADDR Vagues[pbx].Position
				invoke Maze_CollideLayout, ADDR Vagues[pbx].GoTarget, f(0.7), TRUE
			.ELSE
				fld Vagues[pbx].Timer
				fmul f(0.5)
				fstp Vagues[pbx].Timer
				
				invoke Vector32DCopy, ADDR Vagues[pbx].GoTarget, ADDR Vagues[pbx].Position
				mov Vagues[pbx].Rotation, rv(Vector32DAngle, ADDR Vagues[pbx].Position, OFFSET CamPosL)
			.ENDIF
		.ENDIF
		
		invoke bpProcessAnimPlayer, ADDR Vagues[pbx].AnimPlr, deltaFixed
		
		add pbx, SIZEOF Vague
	.ENDW
	pop pbx
	
	;mov pax, VagueCount
	;mov pcx, SIZEOF Vague
	;mul pcx
	;sub pax, SIZEOF Vague
	;invoke Vague_Sort, 0, pax
	ret
Vague_Fixed ENDP
