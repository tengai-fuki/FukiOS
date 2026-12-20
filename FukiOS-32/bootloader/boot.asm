bits 32

section .bss
align 16
stack_shita:
    resb 16384
stack_ue:

section .entry alloc exec nowrite align=16
global _start
extern  shukansuu
extern _bss_start
extern _bss_end

_start:
    cli
    mov edi, _bss_start
    mov ecx, _bss_end
    sub ecx, edi
    xor eax, eax
    cld
    rep stosb

    mov esp, stack_ue
    call shukansuu

yamero:
    hlt
    jmp yamero
