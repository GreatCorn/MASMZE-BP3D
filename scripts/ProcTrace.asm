;   Barebones debug procedure rdtsc tracer through custom prologue & epilogue
;   Specify files to trace their procedures, or define PROC_TRACE_ALL
;TraceFiles TEXTEQU <!<\
;						main.asm,\
;					!>>
IFDEF PROC_TRACE
	option prologue:PROCP
	option epilogue:PROCE
ENDIF

PROCP MACRO procname, flag, parmbytes, localbytes, reglist, userparms
	LOCAL addbytes, newlocal, trace
	; enter
	newlocal = localbytes
	IFDEF PROC_TRACE_TIME
		newlocal = newlocal + 8
	ENDIF
	
	IF newlocal or parmbytes
		push pbp
		mov pbp, psp
	ELSEIFDEF PROC_TRACE_STACK
		push pbp
		mov pbp, psp
	ENDIF
	IF newlocal
		IF (flag AND 16) EQ 0
			addbytes = 0 - newlocal	; replicate weird MASM behavior
			add psp, addbytes		; sub esp, newlocal
		ENDIF
	ENDIF
	; USES registers
	IFNB <reglist>
		FOR r, reglist
			push r
		ENDM
	ENDIF
	
	IFDEF PROC_TRACE_ALL
		trace = 1
	ELSE
		trace = 0
		%FOR fn, TraceFiles
			IFIDNI @FileCur, <fn>
				trace = 1
			ENDIF
		ENDM
	ENDIF
	
	IF trace
		IFDEF PROC_TRACE_TIME
			push eax
			push edx
			rdtsc
			mov DWORD PTR [pbp-8], eax
			mov DWORD PTR [pbp-12], edx
			pop edx
			pop eax
		ENDIF
	ENDIF
	
	EXITM %newlocal
ENDM
PROCE MACRO procname, flag, parmbytes, localbytes, reglist, userparms
	LOCAL newlocal, procsym, procstr, trace, nregs, procTraceStackPass
	
	IFDEF PROC_TRACE_ALL
		trace = 1
	ELSE
		trace = 0
		%FOR fn, TraceFiles
			IFIDNI @FileCur, <fn>
				trace = 1
			ENDIF
		ENDM
	ENDIF
	IF trace
		IFDEF PROC_TRACE_TIME 
			push pax
		ELSEIFDEF PROC_TRACE_FPU
			push pax
		ENDIF
		
		IFDEF PROC_TRACE_TIME
			push pdx
			rdtsc
			sub eax, DWORD PTR [pbp-8]
			sub edx, DWORD PTR [pbp-12]
			procsym CATSTR <procname>,<NameStrE>
			procstr CATSTR <">,<procname>,<">
			%IFNDEF procsym
				.DATA
				procsym DB procstr, 0
				.CODE
			ENDIF
			pushad
			print OFFSET procsym, 9
			popad
			pushad
			print str$(eax), 13, 10
			popad
			pop pdx
		ENDIF
		
		IFDEF PROC_TRACE_FPU
			fnstsw ax
			and ax, 0011100000000000b
			.IF (ax)
				int 3
			.ENDIF
		ENDIF
		
		IFDEF PROC_TRACE_TIME 
			pop pax
		ELSEIFDEF PROC_TRACE_FPU
			pop pax
		ENDIF
	ENDIF
	
	newlocal = localbytes
	IFDEF PROC_TRACE_TIME
		newlocal = newlocal + 8
	ENDIF
	
	; Check stack
	IFDEF PROC_TRACE_STACK
	;IF (newlocal GT 0)
		nregs = 0
		IFNB reglist
			FOR reg, <reglist>
				nregs = nregs + 1
			ENDM
		ENDIF
		pushfd
		push pax
		lea pax, [psp+8]
		sub pax, pbp
		add pax, newlocal + nregs*SIZEOF BPPtr
		jz procTraceStackPass
		int 3
		procTraceStackPass:
		pop pax
		popfd
	;ENDIF
	ENDIF
	
	; USES registers
	IFNB <reglist>
		FOR r, reglist
			pop r
		ENDM
	ENDIF
	; leave
	IF newlocal or parmbytes
		leave
	ELSEIFDEF PROC_TRACE_STACK
		leave
	ENDIF
	IF (flag AND 16)
		ret
	ELSE
		ret parmbytes
	ENDIF
ENDM
