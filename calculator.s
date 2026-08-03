.global _main
.align 2

.data
prompt_num1: .asciz "Enter first number: "
prompt_op: .asciz "Enter operator (+/-/*//): "
prompt_num2: .asciz "Enter second number: "
fmt_int_in: .asciz "%d"
fmt_char_in: .asciz " %c"
fmt_result: .asciz "Result: %d\n"
err_div0: .asciz "Error: division by zero\n"
err_op: .asciz "Error: unknown operator '%c'\n"

.text
_main:
    stp x29, x30, [sp, #-48]!
    mov x29,sp

    adrp x0, prompt_num1@PAGE
    add x0, x0, prompt_num1@PAGEOFF
    bl _printf

    add x8, x29, #16
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, fmt_int_in@PAGE
    add x0, x0, fmt_int_in@PAGEOFF
    bl _scanf
    add sp, sp, #16

    adrp x0, prompt_op@PAGE
    add x0, x0, prompt_op@PAGEOFF
    bl _printf

    add x8, x29, #20
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, fmt_char_in@PAGE
    add x0, x0, fmt_char_in@PAGEOFF
    bl _scanf
    add sp, sp, #16

    adrp x0, prompt_num2@PAGE
    add x0, x0, prompt_num2@PAGEOFF
    bl _printf
    
    add x8, x29, #24
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, fmt_int_in@PAGE
    add x0, x0, fmt_int_in@PAGEOFF
    bl _scanf
    add sp, sp, #16

    ldr w1, [x29, #16]
    ldrb w2, [x29, #20]
    ldr w3, [x29, #24]

    cmp w2, #'+'
    b.eq L_add
    cmp w2, #'-'
    b.eq L_sub
    cmp w2, #'*'
    b.eq L_mul
    cmp w2, #'/'
    b.eq L_div
    b L_unknown_op

L_add:
    add w4, w1, w3
    b L_print_result

L_sub:
    sub w4, w1, w3
    b L_print_result

L_mul:
    mul w4, w1, w3
    b L_print_result

L_div:
    cmp w3, #0
    b.eq L_div_zero
    sdiv w4, w1, w3
    b L_print_result

L_print_result:
    mov w8, w4
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, fmt_result@PAGE
    add x0, x0, fmt_result@PAGEOFF
    bl _printf
    add sp, sp, #16
    b L_exit

L_div_zero:
    adrp x0, err_div0@PAGE
    add x0, x0, err_div0@PAGEOFF
    bl _printf
    b L_exit

L_unknown_op:
    mov w8, w2
    sub sp, sp, #16
    str x8, [sp]
    adrp x0, err_op@PAGE
    add x0, x0, err_op@PAGEOFF
    bl _printf
    add sp, sp, #16
    b L_exit

L_exit:
    mov w0, #0
    ldp x29, x30, [sp], #48
    ret