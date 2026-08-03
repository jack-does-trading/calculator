.global _main
.align 2

.data
prompt: .asciz "Enter a number: "
fmt_in: .asciz "%d"
fmt_out: .asciz "You entered: %d\n"

.text
_main:
    stp x29, x30, [sp, #-32]!
    mov x29, sp

    adrp x0, prompt@PAGE
    add x0, x0, prompt@PAGEOFF
    bl _printf

    add x8, x29, #16
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, fmt_in@PAGE
    add x0, x0, fmt_in@PAGEOFF
    bl _scanf
    add sp, sp, #16

    ldr w8, [x29, #16]
    sub sp, sp, #16
    str x8, [sp]

    adrp x0, fmt_out@PAGE
    add x0, x0, fmt_out@PAGEOFF
    bl _printf
    add sp, sp, #16

    mov w0, #0
    ldp x29, x30, [sp], #32
    ret