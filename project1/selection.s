.text
.extern printf
.global _start

// Selection sort on the 64-bit array a, then print it.
// Registers: x27 = &a, x20 = size, x19 = i, x21 = j, x22 = min index.
// The stack pointer is always moved in multiples of 16: ARM64 requires
// sp to stay 16-byte aligned, and real hardware faults otherwise.

_start:
    adr x27, a
    mov x20, #9 /*size (the array has 9 elements; this said 8)*/
    bl sort1
    bl printarray
    mov x0, #0
    // Flush printf's buffer first: the raw exit syscall skips it, so
    // output was lost whenever stdout was not a terminal
    mov x19, x0
    mov x0, #0
    bl fflush
    mov x0, x19
    mov w8, #93
    SVC #0

sort1: /*outer for loop: for (i = 0; i < size - 1; i++) */
    sub sp, sp, #16
    stur LR, [sp, #0]
    mov x19, #0 /*int i = 0 */
    sub x26, x20, #1 /*size - 1 (computed once, not every pass) */
bigloop:
    cmp x19, x26 /* i < size - 1 */
    b.ge sort1_done
    mov x22, x19 /*min index = i */
    bl sort2 /* find the smallest element in a[i+1..size-1] */
    bl swap /* swap a[min index] and a[i] */
    add x19, x19, #1 /*i++ */
    b bigloop
sort1_done:
    ldur LR, [sp, #0]
    add sp, sp, #16
    br LR

sort2: /*inner for loop: for (j = i + 1; j < size; j++) */
    add x21, x19, #1 /*j = i + 1 (set once, before the loop) */
smallerloop:
    cmp x21, x20 /* j < size */
    b.ge sort2_done
    ldr x9, [x27, x21, lsl #3] /* a[j] (index scaled by 8 bytes) */
    ldr x10, [x27, x22, lsl #3] /* a[min index] */
    cmp x9, x10
    b.ge next_j
    mov x22, x21 /* new minimum found */
next_j:
    add x21, x21, #1
    b smallerloop
sort2_done:
    br LR

swap: /* swap a[min index] and a[i] */
    ldr x9, [x27, x22, lsl #3]
    ldr x10, [x27, x19, lsl #3]
    str x9, [x27, x19, lsl #3]
    str x10, [x27, x22, lsl #3]
    br LR

printarray:     /*for loop to print all the elements in the array */
    sub sp, sp, #16
    stur LR, [sp]
    mov x19, #0 /* i = 0 (it was never reset after sorting) */
loop:
    cmp x19, x20
    b.ge print_done /* i < size */
    ldr x1, [x27, x19, lsl #3]
    ldr x0, =m
    bl printf
    add x19, x19, #1 /* i++ */
    b loop
print_done:
    ldur LR, [sp]
    add sp,sp, #16
    br LR

.data
a: .dword 4, 6, 8, 1, 10, 7, 11, 56, 100
m: .ascii "%d\n\0"
