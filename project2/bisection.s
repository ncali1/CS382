.text
.extern printf
.global _start

// Finds a root of the polynomial
//     p(x) = coeff[0] + coeff[1]*x + ... + coeff[N]*x^N
// on the interval [a, b] with the bisection method, to within epilson.
// p(x) is evaluated with Horner's method.
//
// This file was unfinished (it did not assemble and had no _start). It is
// completed here using the same layout: bisection_method sets things up,
// horner_method evaluates p(x), and bisection does the halving loop.

_start:
    adr x22, coeff // array
    bl bisection_method

    // Print the root (a double is passed to printf in d0)
    fmov d0, d20
    adr x0, root_msg
    bl printf

Exit:
    // Flush printf's buffer, then exit through the raw exit syscall
    mov x0, #0
    bl fflush
    mov x0, #0
    mov w8, #93
    SVC #0


bisection_method:
    sub sp, sp, #16
    str LR, [sp]
    adr x5, a
    LDUR D5, [x5]                   // d5 = a (left end)
    adr x6, b
    LDUR D6, [x6]                   // d6 = b (right end)
    adr x21, epilson
    LDUR D21, [x21]                 // d21 = tolerance
    mov x7, #2
    scvtf D7, x7                    // d7 = 2.0
    bl bisection                    // root ends up in d20
    adr x20, c
    STUR D20, [x20]                 // also store it in c
    ldr LR, [sp]
    add sp, sp, #16
    br LR


horner_method:
    // Evaluates p(d19) and returns it in d0.
    // Horner: start from the highest coefficient, then result = result*x + coeff[i]
    adr x1, N
    ldr x23, [x1]                   // i = N (highest power)
    ldr d0, [x22, x23, lsl #3]      // result = coeff[N]
horner_loop:
    cbz x23, horner_done
    sub x23, x23, #1
    ldr d1, [x22, x23, lsl #3]
    fmul d0, d0, d19
    fadd d0, d0, d1
    b horner_loop
horner_done:
    br LR


bisection:
    // Keeps halving [d5, d6], keeping the half where p changes sign,
    // until the interval is narrower than the tolerance.
    sub sp, sp, #16
    str LR, [sp]
    fmov d19, d5
    bl horner_method
    fmov d8, d0                     // d8 = p(a)
bisection_loop:
    fadd d20, d5, d6
    fdiv d20, d20, d7               // c = (a + b) / 2, the midpoint
    fsub d9, d6, d5
    fcmp d9, d21
    b.le bisection_done             // stop when b - a <= tolerance
    fmov d19, d20
    bl horner_method                // d0 = p(c)
    fcmp d0, #0.0
    b.eq bisection_done             // landed exactly on the root
    fmul d10, d0, d8
    fcmp d10, #0.0
    b.lt keep_left                  // p(a) and p(c) differ in sign: root is in [a, c]
    fmov d5, d20                    // otherwise the root is in [c, b]
    fmov d8, d0
    b bisection_loop
keep_left:
    fmov d6, d20
    b bisection_loop
bisection_done:
    ldr LR, [sp]
    add sp, sp, #16
    br LR


.data
//put array in as normal
coeff:  .double 0.2, 1.9, -0.3, 3.1, 0.2

x:  .double 0
// The interval was [0, 0], which cannot contain a sign change; p(-1) < 0 < p(1)
a:  .double -1
b:  .double 1
c:  .double 0
epilson: .double 0.01
lim: .dword 0
N:      .dword 4
root_msg: .ascii "Root: %f\n\0"
