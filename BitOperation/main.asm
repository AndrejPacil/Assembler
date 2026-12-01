TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data

pocetPrvkov DB 10
PocetCyklov DB 32

 
.code

main PROC
	

	mov ebx, 0
	mov edx, 0 ;maska
	mov ecx, 0

Cycle:
	
	mov eax, 32

	call RandomRange
	mov edx, 1 ; mnozina

	call WriteDec
	call CRLF

	mov cl , al
	shl edx, cl
	or ebx, edx
	mov cl, pocetPrvkov
	dec pocetPrvkov
	
	loop Cycle

	call CRLF

	mov esi, 0
VypisMnoziny:

	mov edx, 0
		
	ror ebx, 1
	adc edx, 0

	cmp edx, 1
	je Vypis
Pokracuj:
	inc esi

	cmp esi, 32
	jle VypisMnoziny
	jmp Koniec

	Vypis:
		mov eax, esi
		call WriteDec
		call CRLF
		jmp Pokracuj
	Koniec:
	

	exit
main ENDP

END main
