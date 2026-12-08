.text
.global _start

// Reads a non-negative integer from standard input, squares it, and prints
// the result, using only the read/write/exit system calls.

_start:
    adr x19, x
    mov x22, #10 // for mul and udiv
    mov x23, #0 
    b read
    
read:
    mov x0, #0
    mov x1, x19
    mov x2, #1 
    mov w8, #63
    SVC #0                           //read function 
    cmp x0, #1
    b.lt convert                     //end of input (or an error) also ends the number;
                                     //without this, input with no newline looped forever
    ldrb w20, [x19]                  //load ONE byte (ldur x20 loaded 8)
    cmp x20, #10                     //compares to newline
    b.eq convert 
    sub x20, x20, #48 
    cmp x20, #9
    b.hi read                        //skip anything that is not a digit 0-9
    mul x23, x23, x22
    add x23, x23, x20
    b read 

convert:                    //converts char in given string to int
    mul x24, x23, x23
    adr x26, squared
    mov x27, #0
    b modulo

modulo:                     //modulo divsion: digits come out last-first
    udiv x25, x24, x22                  //divide by 10
    msub x29, x25, x22, x24             //remainder = n - (n / 10) * 10
    add x29, x29, #48 
    add x21, x27, x26
    strb w29, [x21]                     //store one byte per digit
    add x27, x27, #1
    cbz x25, exit
    mov x24, x25
    b modulo

exit:
    sub x20, x27, #1                    //index of the last digit stored
write:                                  //print digits from last stored to first
    add x24, x20, x26
    mov x0, #1                               // fd == 1
    mov x1, x24 
    mov x2, #1 
    mov w8, #64
    SVC #0 
    sub x20, x20, #1
    cmp x20, #0
    b.ge write                          //(the old loop also printed one byte past the digits)
    adr x19, new
    mov x0, #1
    mov x1, x19 
    mov x2, #1
    mov w8, #64
    SVC #0                              // write function
    mov x0, #0
    mov w8, #93
    SVC #0                               // exit function

.data
    new: .string "\n"

.bss
    x: .space 8                          //room for one input character
    squared: .space 32                   //room for every digit of the square (it was 1 byte)
.end
