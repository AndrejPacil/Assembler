TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc

.data

sequence DW 51,5,3,8,9,6
sequenceLength equ LENGTHOF sequence
message1 DB "The Lowest Number in sequence is : ",0
message2 DB "The index of the LN is : ",0
lowestNum DW ?

.code
IndexOfNumInSequence PROC uses ebx ecx edx esi paSequence , paLength, paNumber

mov esi, 0
mov ecx, 0
mov edx, 0
mov ecx, paLength
mov ebx, paSequence
mov edx, paNumber

Cycle:
	cmp  dx, [ebx + esi * 2]
	je Finish
	inc esi
	loop Cycle
NotInSequence:
	mov eax, -1
	ret

Finish:
	mov eax, esi
	ret
IndexOfNumInSequence ENDP


SmallestNum PROC uses ebx ecx edx esi paSequence, paLength
mov edx, 0
mov ecx, 0
mov eax, 0
mov ecx, paLength
mov ebx, paSequence
mov esi, 0
mov dx, [ebx]
dec ecx
Cycle:
	inc esi
	cmp dx, [ebx + esi * 2 ]
	jg ChangeNumber
	
Continue:
	loop Cycle
	jmp Finish
	
ChangeNumber:
	mov dx, [ebx + esi * 2 ]
	jmp Continue
	
Finish:

	mov eax, edx
	ret 
	SmallestNum ENDP


main PROC

INVOKE SmallestNum, offset sequence, sequenceLength
mov lowestNum, ax
mov edx, offset message1
call WriteString
call WriteDec
call CRLF
INVOKE IndexOfNumInSequence, offset sequence, sequenceLength, lowestNum
mov edx, offset message2
call WriteString
call WriteDec
call CRLF

	exit
main ENDP

END main