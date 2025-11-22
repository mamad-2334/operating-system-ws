global repeat_name
extern puts

section .text

repeat_name:
    push ebp
    mov ebp, esp

    mov eax, [ebp+8]     ; name
    mov ecx, [ebp+12]    ; count

.loop:
    cmp ecx, 0
    je .exit

    push eax
    call puts
    add esp, 4

    dec ecx
    jmp .loop

.exit:
    pop ebp
    ret
