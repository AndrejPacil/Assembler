TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data


dlzka equ 20
input DB dlzka dup(?)

rovnakyPocetSprava DB " je pocet Aciek aj Ociek", 0Ah, 0
viacejASprava DB  " je pocet Aciek a je ich viacej ako Ociek", 0Ah, 0
viacejOSprava DB " je pocet Ociek a je ich viacej ako Aciek", 0Ah, 0







.code
main PROC
	call Clrscr
	mov ecx, dlzka
	mov edx, offset input
	call ReadString
	

	mov eax, 0 ;pocitadlo aciek
	mov ebx, 0 ;pocitadlo ociek
	mov ecx, 0 ;pocitadlo iteracie

Cyklus:
	
	cmp ecx, dlzka
	je VypisPocet

	cmp input[ecx], "A"
	je PridajA

	cmp input[ecx], "O"
	je PridajO

PokracujCyklus:
	inc ecx
	jmp Cyklus
	
PridajA:
	inc eax
	jmp PokracujCyklus

PridajO:
	inc ebx
	jmp PokracujCyklus

Rovnako:
	call WriteDec
	mov edx, offset rovnakyPocetSprava
	call WriteString
	jmp Koniec

ViacejA:
	call WriteDec
	mov edx, offset viacejASprava
	call WriteString
	jmp Koniec

ViacejO:
	mov eax, ebx
	call WriteDec
	mov edx, offset viacejOSprava
	call WriteString
	jmp Koniec

VypisPocet:
	cmp eax,ebx
	je Rovnako

	cmp eax,ebx
	jg ViacejA

	jmp ViacejO
Koniec:
	exit
main ENDP

END main