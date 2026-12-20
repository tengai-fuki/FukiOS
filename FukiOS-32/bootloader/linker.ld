ENTRY(_start)

SECTIONS {
    . = 0x100000;
    .text ALIGN(4096) : { KEEP(*(.entry)) *(.text*) }
    .rodata ALIGN(4096) : { *(.rodata*) }
    .data ALIGN(4096) : { *(.data*) }
    .bss ALIGN(4096) : {
        _bss_start = .;
        *(COMMON) *(.bss*)
        _bss_end = .;
    }
}
