; Net message codes (1-byte header)
ENUML 24
	;	Request player ID and list
	;	Player:	NetPlayer (without PlayerID and SockOnServ)
	E NET_PLAYERS_REQUEST
	
	;	Respond with player ID and list
	;	PlayerID:	DWORD
	;	Magic:		DWORD
	;	GameState:	DWORD
	;	Players:	NetPlayers[NET_MAX_PLAYERS] (256)
	E NET_PLAYERS_RESPONSE
	
	;	Send player volatile info
	;	PlayerVolatile:	NetPlayerVolatile
	E NET_PLAYER_VOLATILE
	
	;	Send all players volatile info
	;	PlayerVolatile:	NetPlayerVolatile[NET_MAX_PLAYERS]
	E NET_PLAYERS_VOLATILE
	
	;	Start game (play beginning animation)
	E NET_START_GAME
	
	;	Start game request (from client to server to all clients)
	E NET_START_GAME_REQUEST
	
	;	Restart game
	E NET_RESTART
	
	;	Maze lobby state for players just joining
	;	MazeStateTimer:		REAL4
	E NET_MAZE_STARTING
	
	;	Trigger next maze layer
	E NET_MAZE_PROGRESS
	
	;	Report all volatile maze elements and their volatile attributes (useful
	; for players joining in the middle of the round which generate the same
	; elements, the state of which could have been changed throughout the round)
	;	See NetMazeElements struct
	E NET_MAZE_ELEMENTS
	
	;	Report all volatile entity states and their state-defining attributes
	;	See NetMazeEntities struct
	E NET_MAZE_ENTITIES
	
	;	Send current leaderboard of player indexes (upon completion)
	;	Leaderboard:	BYTE[NET_MAX_PLAYERS] (8)
	;	PlayersAlive:	DWORD
	E NET_LEADERBOARD
	
	;	Send maze cell assignment
	;	MazePublicPos:	Vector2 (8)
	;	MazePublicVal:	BYTE
	E NET_MAZE_CHANGES
	
	;	Send various game state data
	;	See NetGameStates struct
	E NET_GAME_STATES
	
	;	Send play sound request at position
	;	Sound:	DWORD
	; 	Position: Vector3
	E NET_SOUND
	
	;	Send text message
	;	Message:	BYTE[256] (256)
	E NET_MESSAGE
	
NET_PLAYER_FACES EQU 6

NetGameStates STRUCT
	NetMsgType		BYTE ?
	
	FreezeTime BPBool ?
NetGameStates ENDS
	
NetMazeElements STRUCT
	NetMsgType		BYTE ?
	
	PlrGlyphs			DWORD ?
	PlrGlyphsInMaze		DWORD ?
	PlrGlyphPos			Vector3 7 DUP (<?,?,?>)
	PlrGlyphRot			REAL4 7 DUP (?)
	MazeAirlockState	BPBool MAZE_AIRLOCKS_MAX DUP (FALSE)
	MazeCheck			BYTE ?
	MazeElevator		BYTE ?
	MazeItems			BYTE ?
	MazeKeyPos			Vector3 <?,?,?>
	MazeLocked			BYTE ?
	MazePowerup			BYTE ?
	MazeShop			BYTE ?
	MazeSlam			BYTE ?
	MazeTeleport		BYTE ?
	MazeTram			BYTE ?
	MazeTramPos			Vector3 <?,?,?>
	MazeTramRot			REAL4 ?
	MazeTramSpeed		REAL4 ?
NetMazeElements ENDS

; bunch of garbage gotta clean it
NetMazeEntities STRUCT	; was 163
	NetMsgType		BYTE ?
	
	HBD					BYTE ?
	HBDCell				Vector2 <?,?>
	HBDPos				Vector2 <?,?>
	HBDRot				REAL4 ?
	HBDTimer			REAL4 ?
	HDL					BYTE ?
	HDLCloseT			Vector3 <?,?,?>
	HDLPos				Vector3 <?,?,?>
	HDLRot				REAL4 ?
	HDLSpeed			REAL4 ?
	HDLStackPtr			BPPtr ?
	HDLState			SDWORD ?
	HDLTarget			REAL4 ?
	HDLTimer			REAL4 ?
	Kubale				BYTE ?
	KubalePos			Vector3 <?,?,?>
	KubaleRot			REAL4 ?
	Shilbrik			BYTE ?
	ShilbrikCellT		Vector2 <?,?>
	ShilbrikCrawling	BPBool ?
	ShilbrikPatience	REAL4 ?
	ShilbrikPos			Vector3 <?,?,?>
	ShilbrikRot			REAL4 ?
	ShilbrikTarget		Vector3 <?,?,?>
	Vebra				BYTE ?
	Virdya				BYTE ?
	VirdyaBlinkTimer	REAL4 ?
	VirdyaLookPos		Vector3 <>
	VirdyaPos			Vector3 <>
	VirdyaRot			REAL4 0.0
	VirdyaSpeed			REAL4 0.0
	VirdyaStrafe		SDWORD 0
	Wmblyk				BYTE ?
	WmblykPos			Vector3 <?,?,?>
	WmblykRot			REAL4 ?
	WmblykStateVal		REAL4 ?
	WmblykStrPlr		DWORD ?
NetMazeEntities ENDS
	
NPS_WOUNDED 		EQU 1
NPS_CROUCH			EQU 2
NPS_COMPASS			EQU 4
NPS_MAP				EQU 8
NPS_POWERUPS		EQU 1110000000000000b
NPS_POWERUP_SHIFT	EQU 13
NPS_SLEDGEHAMMER	EQU 1 shl NPS_POWERUP_SHIFT
NPS_CAMERA			EQU 2 shl NPS_POWERUP_SHIFT
NPS_BARBARETKI		EQU 3 shl NPS_POWERUP_SHIFT
NPS_METHYLPHENIDATE	EQU 4 shl NPS_POWERUP_SHIFT


NET_BUFFER_SIZE	EQU 320
NET_MAX_PLAYERS	EQU 8

; 32-byte struct, shift value is 5
NetPlayer STRUCT
	PlayerID	DWORD -1
	SockOnServ	DWORD 0
	Skin		BYTE 0
	IsHost		BYTE 0
	Dummy		BYTE 0
	Username	BYTE 21 dup (0)
NetPlayer ENDS
NetPlayerShift	EQU 5

NET_VISIBLE_LOCAL	EQU 1
NET_VISIBLE_GLOBAL	EQU 2

NetPlayerLocal STRUCT
	BlinkTimer	REAL4 0.0
	FaceTex		WORD 0
	Visible		WORD 0
	BodyRot		REAL4 0.0
	Position	Vector3 <>
	Rotation	Vector2 <>
NetPlayerLocal ENDS

; 32-byte struct, shift value is 5
NetPlayerVolatile STRUCT
	Score		DWORD 0
	PlrState	WORD 0
	NetState	WORD 0
	BodyRot		REAL4 0.0
	Position	Vector3 <>
	Rotation	Vector2 <>
NetPlayerVolatile ENDS
NetPlayerVShift	EQU 5

Net_Close PROTO
Net_Connect PROTO :LPVOID
Net_FindPlrByID PROTO :DWORD
Net_FormRespond PROTO :SOCKET, :BPPtr
Net_FormSend PROTO :BYTE, :SOCKET
Net_GetClosestPlr PROTO :BPPtr, :DWORD
Net_Host PROTO
Net_LeaderboardAppend PROTO :DWORD
Net_LeaderboardClear PROTO
Net_LeaderboardCheck PROTO :DWORD
Net_PlayerDot PROTO :BPPtr
Net_PlayerRemove PROTO :DWORD
Net_PlayersClear PROTO
Net_PopulateVolatile PROTO :BPPtr
Net_ProcessLoop PROTO :LPVOID
Net_ScoreAdd PROTO :SDWORD
Net_SetColorBySkin PROTO :BYTE, :REAL4

.CONST
MeshPlrHeadOff	Vector3 <0.0, 0.2, -0.04>

.DATA
NetPort			SWORD 5001
NetPortStr		DB "5001", 0, 0
NetServerAddr	DB "127.0.0.1", 7 dup (0)
NetSock			SOCKET 0
NetHosting		BPBool FALSE
NetNotify		BPBool TRUE

NetMagic		DWORD 0
NetPlayers		NetPlayer NET_MAX_PLAYERS dup (<>)
NetPlayersV		NetPlayerVolatile NET_MAX_PLAYERS dup (<>)
NetPlayersVL	NetPlayerLocal NET_MAX_PLAYERS dup (<>)	; Local interpolated
NetPlayersCount DWORD 0
NetPlayerID		DWORD -1
NetUnformed		BPBool TRUE

NetEntitiesClient	BPBool FALSE

NetPlayersAnim	BPAnimPlayer NET_MAX_PLAYERS dup (<>)
NetPlayersMesh	BPMesh NET_MAX_PLAYERS dup (<>)
NetPlayersScarf	BPPtr NET_MAX_PLAYERS dup (0)
NetPlayersScVel	BPPtr NET_MAX_PLAYERS dup (0)
NetPlayersPosP	Vector2 NET_MAX_PLAYERS dup (<>)
NetPlayersSpeed	REAL4 NET_MAX_PLAYERS dup (0.0)
NetPlayersAlive	DWORD 0
NetPlayersColl	BPBool NET_MAX_PLAYERS dup (FALSE)
NetLeaderboard	BYTE NET_MAX_PLAYERS dup (-1)

NetPlrConnStr	BYTE 128 DUP (0)
NetFinishStr	BYTE 128 DUP (0)
NetScoreStr		BYTE 64 DUP (0)

NetScore	DWORD 0
NetUIScoreL	REAL4 0.0

NetVolatileTimer	REAL4 0.0, 0.064	; Send volatile info timer, interval

NetSpectateID	DWORD 0
NetSpectateFP	BPBool FALSE

.DATA?
MeshPlrHeadPtr	BPPtr ?
NetSound		DWORD ?
NetSoundPos		Vector3 <?,?,?>