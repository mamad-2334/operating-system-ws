global asm_main2

section .data
    num1 dd 13
    num2 dd 29

section .text
asm_main2:
    mov eax, [num1]
    add eax, [num2]
    ret
