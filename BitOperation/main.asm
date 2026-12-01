TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data


setX DWORD 0
numOfElem DB 10
upperLimit DB 32
 
.code

GenerateSet PROC uses eax ebx ecx edx, paSet:PTR DWORD

mov eax, 0
mov ecx, 0
mov ebx, 0
mov cl, numOfElem

Cycle:
	push ecx

	mov al, upperLimit
	call RandomRange
	call WriteDec
	call CRLF

	mov cl, al
	mov edx, 1
	sal edx, cl
	or ebx, edx

	pop ecx
	loop Cycle

	mov esi, paSet
	mov [esi], ebx
ret
GenerateSet ENDP

WriteSet PROC uses eax ebx ecx edx esi, paSet

mov edx, 0
mov esi, 0
mov ecx, 0
mov cl, upperLimit
mov ebx, paSet

Cycle:
	mov edx,0

	ror ebx, 1 
	adc edx,0
	cmp edx,1
	je Vypis
Continue:
	inc esi
	loop Cycle
	ret


Vypis:
	mov eax, esi
	call WriteDec
	call CRLF
	jmp Continue





ret
WriteSet ENDP



main PROC
	INVOKE GenerateSet, ADDR setX
	call CRLF
	INVOKE WriteSet, setX
	exit
main ENDP

END main
