TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc

.data
sequence  DW 1, 3, 4, 5, 6, 9, 20, 44, 59, ?
seqLength equ LENGTHOF sequence

.code

AddNumToSeq PROC uses eax ebx ecx edx esi paSequence, paLength

mov ebx, paSequence
mov ecx, paLength
mov esi, 0


call ReadDec

Cycle:
	cmp [ebx + esi * 2], eax
	jg AddToSeq




AddToSeq:
	mov [ebx + esi * 2], eax




	




ret
AddNumToSeq ENDP

main PROC



INVOKE AddNumToSeq, offset sequence, seqLength

mov eax, 0
mov ax, sequence[4]
call WriteDec


	exit
main ENDP

END main