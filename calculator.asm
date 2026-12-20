; Calculator Application - EMU8086 / 8086 DOS
; Educational COAL project. Signed 16-bit integer calculator.
; Supported result range: -32768 to 32767.
; Browser GUI is a separate demonstration and is not connected to this file.

.model small
.stack 100h
.data
titleMsg db 13,10,'========== CALCULATOR (EMU8086) ==========',13,10,'$'
menuMsg db 13,10,'1. Addition',13,10,'2. Subtraction',13,10,'3. Multiplication',13,10,'4. Division',13,10,'5. Clear / Reset',13,10,'6. Exit',13,10,'Choose operation: $'
firstMsg db 13,10,'Enter first integer: $'
secondMsg db 13,10,'Enter second integer: $'
resultMsg db 13,10,'Result: $'
zeroMsg db 13,10,'Cannot divide by zero!',13,10,'$'
overflowMsg db 13,10,'Result outside supported 16-bit range.',13,10,'$'
invalidMsg db 13,10,'Invalid choice. Try again.',13,10,'$'
clearedMsg db 13,10,'Calculator cleared.',13,10,'$'
byeMsg db 13,10,'Goodbye!',13,10,'$'
newline db 13,10,'$'
.code
main proc
 mov ax,@data
 mov ds,ax
menu:
 lea dx,titleMsg
 mov ah,09h
 int 21h
 lea dx,menuMsg
 mov ah,09h
 int 21h
 mov ah,01h
 int 21h
 cmp al,'1'
 je addition
 cmp al,'2'
 je subtraction
 cmp al,'3'
 je multiplication
 cmp al,'4'
 je division
 cmp al,'5'
 je clear_calc
 cmp al,'6'
 je exit_program
 lea dx,invalidMsg
 mov ah,09h
 int 21h
 jmp menu
addition:
 call get_two
 mov ax,bx
 add ax,cx
 jo overflow
 jmp result
subtraction:
 call get_two
 mov ax,bx
 sub ax,cx
 jo overflow
 jmp result
multiplication:
 call get_two
 mov ax,bx
 imul cx
 jo overflow
 jmp result
division:
 call get_two
 cmp cx,0
 je divide_zero
 mov ax,bx
 cwd
 idiv cx
 jmp result
get_two:
 lea dx,firstMsg
 mov ah,09h
 int 21h
 call read_number
 mov bx,ax
 lea dx,secondMsg
 mov ah,09h
 int 21h
 call read_number
 mov cx,ax
 ret
result:
 lea dx,resultMsg
 mov ah,09h
 int 21h
 call print_number
 lea dx,newline
 mov ah,09h
 int 21h
 jmp menu
overflow:
 lea dx,overflowMsg
 mov ah,09h
 int 21h
 jmp menu
divide_zero:
 lea dx,zeroMsg
 mov ah,09h
 int 21h
 jmp menu
clear_calc:
 lea dx,clearedMsg
 mov ah,09h
 int 21h
 jmp menu
exit_program:
 lea dx,byeMsg
 mov ah,09h
 int 21h
 mov ax,4c00h
 int 21h
main endp

; Read signed decimal input. Returns value in AX.
read_number proc
 push bx
 push cx
 push dx
 xor bx,bx
 xor si,si
read_char:
 mov ah,01h
 int 21h
 cmp al,13
 je read_done
 cmp al,'-'
 jne digit_check
 cmp bx,0
 jne digit_check
 mov si,1
 jmp read_char
digit_check:
 cmp al,'0'
 jb read_char
 cmp al,'9'
 ja read_char
 sub al,'0'
 xor ah,ah
 mov cx,ax
 mov ax,bx
 mov dx,10
 mul dx
 add ax,cx
 mov bx,ax
 jmp read_char
read_done:
 mov ax,bx
 cmp si,1
 jne read_return
 neg ax
read_return:
 pop dx
 pop cx
 pop bx
 ret
read_number endp

; Print signed integer in AX.
print_number proc
 push ax
 push bx
 push cx
 push dx
 cmp ax,0
 jge magnitude
 mov dl,'-'
 mov ah,02h
 int 21h
 neg ax
magnitude:
 xor cx,cx
 mov bx,10
 cmp ax,0
 jne make_digits
 mov dl,'0'
 mov ah,02h
 int 21h
 jmp print_done
make_digits:
 xor dx,dx
 div bx
 push dx
 inc cx
 cmp ax,0
 jne make_digits
write_digits:
 pop dx
 add dl,'0'
 mov ah,02h
 int 21h
 loop write_digits
print_done:
 pop dx
 pop cx
 pop bx
 pop ax
 ret
print_number endp
end main
