.text
.extern printf
.global _start


// solve y= 2.5x^3-15.5x^2+20x+15 on bounds [-0.5,5]
//
// Midpoint Riemann sum. Starts with n rectangles and keeps doubling n until
// two successive sums differ by less than .001, then prints the result.
// (The old version never called the integral code: it printed the answer as
// a hard-coded string, and its strings were missing their '\0' terminators.)

_start:
    bl intergral                    // d26 = final sum, x25 = rectangles used

    adr x0, output_str
    fmov d0, d26
    mov x1, x25
    bl printf

    // Flush printf's buffer, then exit through the raw exit syscall
    mov x0, #0
    bl fflush
    mov x0, #0
    mov w8, #93
    SVC #0

intergral:
    sub sp, sp, #16
    str lr, [sp]
    adr x3, a
    ldur D3, [x3]                   // a
    adr x4, b
    ldur D4, [x4]                   // b
    adr x5, n
    ldur D5, [x5]                   // n (number of rectangles, as a double)
    adr x6, num1    //2.5
    ldur D6, [x6]
    adr x7, num2    //15.5
    ldur D7, [x7]
    adr x8, num3    //0.5
    ldur D8, [x8]
    adr x9, form1
    ldur D9, [x9]   //20
    adr x10, form2
    ldur D10, [x10] //15
    adr x11, tolerance
    ldur D18, [x11] //.001
    fmov D28, #1.0                  // 1, for i++
    fmov D29, #2.0                  // 2, for doubling n

    bl rienmann_sum
    fmov D27, D26                   // previous sum
refine:
    fmul D5, D5, D29                // n = n * 2
    bl rienmann_sum                 // d26 = sum with the new n
    fsub D17, D26, D27
    fabs D17, D17
    fmov D27, D26
    fcmp D17, D18
    b.ge refine                     // keep going until the change is < .001

    fcvtzs x25, D5                  // rectangles used, as an integer
    ldr lr, [sp]
    add sp, sp, #16
    br lr


rienmann_sum:
    // d26 = sum over i of f(a + (i + 0.5) * c) * c, with c = (b - a) / n
    sub sp, sp, #16
    str lr, [sp]
    fsub D15, D4, D3
    FDIV D23, D15, D5               // c = (b-a)/n (it divided by an unset register)
    fmov D24, xzr                   // i = 0
    fmov D26, xzr                   // sum = 0
sum_loop:
    fcmp D24, D5
    b.ge sum_done
    fadd D25, D24, D8               // i + 0.5
    fmul D1, D25, D23
    fadd D1, D1, D3                 // x = a + (i + 0.5) * c, the midpoint
    bl func                         // d0 = f(x)
    fmul D0, D0, D23                // area = f(x) * c
    fadd D26, D26, D0
    fadd D24, D24, D28              // i++
    b sum_loop
sum_done:
    ldr lr, [sp]
    add sp, sp, #16
    br lr


func:
    fmul D11, D1, D1
    fmul D11, D11, D1       //x^3
    fmov D19, D11
    fmul D19, D19, D6     // 2.5x^3
    fmul D12, D1, D1        //x^2
    fmov D20, D12
    fmul D20, D20, D7    //15.5x^2
    fmul D21, D1, D9       //20x
    fsub D13, D19, D20
    fadd D14, D13, D21
    fadd D14, D14, D10
    fmov D0, D14
    br lr


.data
a: .double   -0.5   //left limit
b: .double   5.0   //right limit
n: .double   10   //# of rectangles to start with
x: .double    0
c: .double    0
r: .double    0

num1: .double 2.5
num2: .double 15.5
num3: .double 0.5
form1: .double 20
form2: .double 15
count: .double 1
tolerance: .double 0.001

output_str: .ascii "Integral is about %f (%ld rectangles; difference from the previous sum is under .001)\n\0"
.end
