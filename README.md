# ARM64 Assembly Calculator (macOS)

A simple command-line calculator written entirely in **ARM64 Assembly** for **Apple Silicon Macs** using the **macOS ABI (AAPCS64 calling convention)**.

The calculator accepts two integers and an arithmetic operator from the user and performs:

- ➕ Addition
- ➖ Subtraction
- ✖️ Multiplication
- ➗ Division
- Invalid operator handling
- Division-by-zero protection

---

## Demo

```text
Enter first number: 15
Enter operator (+/-/*//): *
Enter second number: 4

Result: 60
```

Division by zero:

```text
Enter first number: 15
Enter operator (+/-/*//): /
Enter second number: 0

Error: division by zero
```

Unknown operator:

```text
Enter first number: 8
Enter operator (+/-/*//): %

Error: unknown operator '%'
```

---

# Concepts Used

This project is intentionally simple so that every line of assembly teaches an important concept.

## 1. ARM64 Registers

General purpose registers:

| Register | Purpose |
|----------|----------|
| x0-x7 | Function arguments |
| w0-w7 | Lower 32 bits of x-registers |
| x29 | Frame Pointer |
| x30 | Link Register (Return Address) |
| sp | Stack Pointer |

Example:

```asm
ldr w1, [x29,#16]
```

Loads a 32-bit integer from the stack into register `w1`.

---

## 2. Stack Frame

Every function creates its own stack frame.

```asm
stp x29, x30, [sp,#-48]!
mov x29, sp
```

This:

- allocates stack memory
- saves the old frame pointer
- saves the return address
- creates a new stack frame

At the end:

```asm
ldp x29, x30, [sp],#48
ret
```

restores everything before returning.

---

## 3. Calling the C Standard Library

Instead of implementing input/output manually, this project calls:

- `printf`
- `scanf`

Example:

```asm
bl _printf
```

`bl` means **Branch with Link**, which:

- jumps to the function
- stores the return address in `x30`

---

## 4. macOS ARM64 Calling Convention

macOS follows the ARM64 ABI.

Function arguments are passed through registers.

For example,

```c
printf("Result: %d\n", result);
```

becomes

```asm
x0 -> format string
x1 -> result
```

Variadic functions like `printf` and `scanf` require additional stack space, which is why the program temporarily reserves stack memory before each call.

---

## 5. Memory Addressing

Global strings live in the `.data` section.

Their addresses are loaded using:

```asm
adrp
add
```

Example:

```asm
adrp x0, prompt@PAGE
add x0, x0, prompt@PAGEOFF
```

This is how ARM64 constructs full 64-bit addresses.

---

## 6. Branching

Assembly has no `if`.

Instead:

```asm
cmp w2,#'+'
b.eq L_add
```

Compare the operator and jump to the correct code block.

This behaves like:

```c
if(op == '+')
```

---

## 7. Arithmetic Instructions

Addition

```asm
add w4,w1,w3
```

Subtraction

```asm
sub w4,w1,w3
```

Multiplication

```asm
mul w4,w1,w3
```

Division

```asm
sdiv w4,w1,w3
```

---

## 8. Error Handling

Division by zero:

```asm
cmp w3,#0
b.eq L_div_zero
```

Unknown operator:

```asm
b L_unknown_op
```

Instead of crashing, the program prints descriptive error messages.

---

## Project Structure

```
calculator.s
README.md
```

---

## Build

```bash
as calculator.s -o calculator.o

clang calculator.o -o calculator
```

Run:

```bash
./calculator
```
