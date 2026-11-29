TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc

.data

sequenceSize equ 20
sequence DW sequenceSize dup(?)

.code

ReadSequence PROC uses  ebx ecx esi paSequence, paSize
mov eax, 0
mov ebx, paSequence
mov edx, paSize
mov esi, 0


Cycle:
	
	call ReadDec
	mov ebx[ebx + esi * 2], eax

	mov eax, ebx
	call WriteDec





ret
ReadSequence ENDP

main PROC

INVOKE ReadSequence, offset sequence, sequenceSize

	exit
main ENDP

END main