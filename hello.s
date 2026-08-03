.global _main
.align 2

.data
message: .asciz "Hello from ARM64 assembly!\n"

.text
_main:
    // Prologue : save frame pointer / link register, 16-byte aligned
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    // printf(message)
    adrp x0, message@PAGE
    add x0, x0, message@PAGEOFF
    bl _printf

    // return 0;
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret