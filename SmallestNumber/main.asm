TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data

postupnost DW 51,1,3,8,9,2
dlzka equ LENGTHOF postupnost
sprava1 DB "NAjmenise cislo je : ",0
sprava2 DB "Poradie cisla v zozname je: ",0
medzera DB " ",0Ah



 
.code

main PROC

mov esi, 1
mov eax, 0
mov ax, postupnost
mov ebx, 0

Cyklus:
	
	cmp esi, dlzka
	je Koniec
	cmp postupnost[esi], ax
	jle ZmenCislo


	inc esi
	jmp Cyklus
ZmenCislo:
	
	mov ax, postupnost[esi]
	mov ebx, esi
	inc esi
	jmp Cyklus

Koniec:
	mov edx, offset sprava1
	call WriteString
	mov edx, offset medzera
	call WriteString
	call WriteDec
	mov edx, offset medzera
	call WriteString
	mov edx, offset sprava2
	call WriteString
	mov edx, offset medzera
	mov eax, ebx
	
	call WriteDec


	

	exit
main ENDP

END main
prerorbit na proceduru