TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data ;zasobnik
myMessage BYTE "Assembly language program example",0Ah,0

input DW 5 dup(?)
delitel DW 10
string DW 5 dup(?)

 

.code ;zasobnik
main PROC  

	call Clrscr
	mov ax, input
	call ReadDec 
	push 0
	mov esi,0


Cyklus:
	mov dx, 0
;dx zvysok
;ax cele cislo
;dx:ax citatel
	cmp ax, 0
	je Vypis
	div delitel

	add dx, 48
	push dx
	jmp Cyklus
	
Vypis:
	pop ax
	cmp al, '0'
	je Koniec
	mov string[esi], ax

	mov ax, 0
	inc esi
	jmp Vypis


	Koniec:
	mov edx, offset string
	call WriteString

	exit
main ENDP

END main
 