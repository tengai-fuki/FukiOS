bits 16
org 0x7C00

%ifndef KERNEL_SECTORS
%define KERNEL_SECTORS 64      ; 64 * 512 = 32 KB (ileride buyutebilirsin)
%endif

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    jmp 0x0000:.cs_ok          ; Bazi BIOS'lar 0x07C0:0000'dan girer, duzeltelim
.cs_ok:
    mov [boot_drive], dl       ; BIOS acilis surucusunu DL'de verir
    sti

    ; Cekirdegi LBA (int 0x13, AH=0x42) ile 0x10000'e oku
    mov si, dap
    mov ah, 0x42
    mov dl, [boot_drive]
    int 0x13
    jc disk_error

    ; Fast A20 (1 MB ustu bellegin kilidini ac)
    cli
    in al, 0x92
    test al, 2
    jnz .a20_ok
    or al, 2
    and al, 0xFE               ; Bit 0 (CPU reset) kapali kalsin
    out 0x92, al
.a20_ok:

    ; GDT yukle ve 32-bit Protected Mode'u ac
    lgdt [gdt_desc]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:pm32              ; Far jump ile 32-bit kod segmentine gec

disk_error:
    mov ah, 0x0E
    mov al, 'E'
    xor bx, bx
    int 0x10
.hang:
    hlt
    jmp .hang

bits 32
pm32:
    mov ax, 0x10               ; 32-bit veri segmenti
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000           ; Gecici guvenli stack

    ; Cekirdegi 0x10000 -> 0x100000 (1 MB) adresine kopyala
    cld
    mov esi, 0x10000
    mov edi, 0x100000
    mov ecx, (KERNEL_SECTORS * 512) / 4
    rep movsd

    jmp 0x08:0x100000          ; FukiOS-32 cekirdegine atla!

boot_drive: db 0

align 4
dap:
    db 0x10                    ; DAP boyutu (16 bayt)
    db 0x00                    ; Rezerve
    dw KERNEL_SECTORS          ; Okunacak sektor sayisi
    dw 0x0000                  ; Hedef offset
    dw 0x1000                  ; Hedef segment (0x1000:0000 = 0x10000)
    dq 1                       ; LBA 1 (MBR'dan hemen sonraki sektor)

align 8
gdt_start:
    dq 0x0000000000000000      ; 0x00: Null descriptor
gdt_code:
    dw 0xFFFF
    dw 0x0000
    db 0x00
    db 10011010b               ; Present, Ring 0, Code, Exec/Read
    db 11001111b               ; 4 KB granularity, 32-bit
    db 0x00
gdt_data:
    dw 0xFFFF
    dw 0x0000
    db 0x00
    db 10010010b               ; Present, Ring 0, Data, Read/Write
    db 11001111b
    db 0x00
gdt_end:

gdt_desc:
    dw gdt_end - gdt_start - 1
    dd gdt_start

; Gercek PC BIOS'larinin USB'yi bootable HDD gormesi icin tek aktif kayit
times 446 - ($ - $$) db 0
    db 0x80                    ; Bootable
    db 0x00, 0x02, 0x00        ; Baslangic CHS
    db 0xDA                    ; Non-FS data
    db 0xFE, 0xFF, 0xFF        ; Bitis CHS (LBA sentinel)
    dd 1                       ; LBA baslangic
    dd KERNEL_SECTORS          ; Sektor sayisi
times 48 db 0

dw 0xAA55                      ; BIOS imzasi
