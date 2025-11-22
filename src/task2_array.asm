global sum_array

section .text

sum_array:
    push ebp
    mov ebp, esp

    sub esp, 400      ; space for 100 ints

    mov ecx, 1
    mov esi, esp
    mov edi, 0

.loop:
    cmp ecx, 101
    jge .done_fill

    mov [esi + (ecx-1)*4], ecx
    add edi, ecx
    inc ecx
    jmp .loop

.done_fill:
    mov eax, edi
    mov esp, ebp
    pop ebp
    ret
