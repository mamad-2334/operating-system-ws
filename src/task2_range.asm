global range_sum

section .text

range_sum:
    push ebp
    mov ebp, esp

    mov eax, [ebp+8]     ; a
    mov ebx, [ebp+12]    ; b

    cmp eax, 1
    jl .invalid
    cmp ebx, 100
    jg .invalid
    cmp eax, ebx
    jg .invalid

    mov ecx, ebx
    sub ecx, eax
    inc ecx

    mov edx, eax
    add edx, ebx

    mov eax, ecx
    mul edx
    shr eax, 1
    jmp .done

.invalid:
    mov eax, -1

.done:
    pop ebp
    ret
