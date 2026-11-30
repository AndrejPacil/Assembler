TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc

.data
sequence  DW 1, 3, 4, 5, 6, 9, 20, 44, 59, ?
seqLength equ LENGTHOF sequence

.code
MoveSequence PROC uses eax ebx ecx edx esi paSequence, paIndex, paSize, paNumToInsert
mov ecx, paSize ; 9

mov ebx, paSequence
mov esi, paIndex ; 1
mov eax, paNumtoInsert
mov edx, 0

PushCycle:
	push [ebx + esi * 2]
	inc esi
	loop PushCycle
	mov esi, paIndex
	mov ecx, paSize
	mov [ebx + esi * 2], ax

	mov edx,ebp
	sub edx, 20
	inc esi
	
MoveCycle:
	
	sub edx, 4
	mov ax, [edx] ;toto je 3 28 je 4
	mov [ebx + esi * 2], ax
	inc esi
	loop MoveCycle

	mov eax, 0
	mov eax, paSize
	imul eax, 4

	add esp, eax
ret 
MoveSequence ENDP

AddNumToSeq PROC uses eax ebx ecx edx esi paSequence, paLength
mov ebx, paSequence
mov ecx, paLength
mov esi, 0
mov edx, 0 ;cislo na vlozenie
mov eax, 0
dec ecx

call ReadDec
mov edx, eax
call CRLF
call CRLF
call CRLF

Cycle:
	
	cmp [ebx + esi * 2], dx
	jg AddToSeq
	inc esi
	loop Cycle
	mov [ebx + esi * 2], dx	
	ret
AddToSeq:
	INVOKE MoveSequence, ebx, esi, ecx, edx
ret
AddNumToSeq ENDP
main PROC

INVOKE AddNumToSeq, offset sequence, seqLength

mov eax, 0
mov esi, 0
cyklus:
	cmp esi, 10
	je Finish
mov ax, sequence[esi * 2]
call WriteDec
call CRLF
inc esi
jmp cyklus
Finish:

	exit
main ENDP

END main