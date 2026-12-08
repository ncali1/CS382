# CS 382 - Computer Architecture and Organization (ARM64 assembly and C)

AArch64 assembly labs and projects, plus C labs on debugging with gdb and linked lists.

## How to run

The assembly runs on Linux through the AArch64 cross tools and QEMU, as in each folder's `compile.sh`:

```bash
./compile.sh selection    # assembles selection.s, links with libc, runs it under qemu-aarch64
```

## Projects

| Project | Changes | Checked |
|---|---|---|
| [Project 1](project1/) | 3 fixes | Prints `1 4 6 7 8 10 11 56 100` (printed the unsorted array before). |
| [Project 2](project2/) | 1 fix | Prints `Root: -0.105469`; the true root is -0.1019, within the 0.01 tolerance. |
| [Lab 6](382lab6/) | 1 fix | Outputs: 23, `Value of f: 8`, `Value of c: 3`, `Sum: 55`. |
| [Lab 7](382lab7/) | none needed | Prints `Max value of array: 10`. |
| [Lab 9](382lab9/) | 3 fixes | Finds 1, 7, 56, 100 at the right indexes; reports 0 and 5 as not found. |
| [Lab 10](382lab10/) | 1 fix | Prints `74.106585` with 320 rectangles; the exact value is 74.106771. |
| [Lab 11](382lab11/) | 2 fixes | Correct pairs for the sample data, and for a variant where the skipped pair is the farthest. |
| [Lab 12](382lab12/) | 2 fixes | 12 -> 144, 0 -> 0, 99999 -> 9999800001, and input without a newline. |
| [gdb lab](gdb/) | 2 fixes | Test program runs clean under valgrind. |
| [Playlist](playlist/) | 3 fixes | Scripted add/remove/print session; valgrind clean. |
| [Lab 5](382lab5/) | none needed | - |
| [Lab 8](382lab8/) | none needed | - |

## Changes in detail

The original code and structure were kept; each item below says what was wrong and what was done.

**All assembly programs:** Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

### Project 1 - selection sort

Folder: [`project1/`](project1/)

Sorts a 64-bit integer array in place with selection sort and prints it.

- The sort did not work: it loaded from index values as if they were addresses, `swap` swapped a slot with itself, the loops exited through the wrong label, and the printing index was never reset. Rewrote it within the same `sort1`/`sort2`/`swap`/`printarray` structure.
- Size was 8 for a 9-element array.
- The stack pointer was moved by 8 bytes; ARM64 requires 16-byte alignment and real hardware faults (QEMU does not check). Now 16.

*Checked:* Prints `1 4 6 7 8 10 11 56 100` (printed the unsorted array before).

### Project 2 - bisection root finder

Folder: [`project2/`](project2/)

Finds a root of a polynomial with the bisection method, evaluating it with Horner's method.

- The file was unfinished: it did not assemble (an `fmul` with no operands), had no `_start`, and the interval was [0, 0]. Completed it using the same `bisection_method`/`horner_method`/`bisection` layout, with the interval [-1, 1].

*Checked:* Prints `Root: -0.105469`; the true root is -0.1019, within the 0.01 tolerance.

### Lab 6 - branches and loops

Folder: [`382lab6/`](382lab6/)

Array sum, if/else, and a counting loop.

- `if2.s`: the format string had no `\0`, so `printf` read past its end.

*Checked:* Outputs: 23, `Value of f: 8`, `Value of c: 3`, `Sum: 55`.

### Lab 7 - recursive maximum

Folder: [`382lab7/`](382lab7/)

Recursive max of an array.

No changes were needed.

*Checked:* Prints `Max value of array: 10`.

### Lab 9 - binary search

Folder: [`382lab9/`](382lab9/)

Reads a number with `scanf` and binary-searches a sorted array.

- The number read was put in `x1` but the search compared against `x21`, which was never set.
- The branches were swapped: when the middle element was too big it still moved `right`, and the other branch returned from the function instead of continuing.
- The "not found" message printed a garbage value instead of the number.

*Checked:* Finds 1, 7, 56, 100 at the right indexes; reports 0 and 5 as not found.

### Lab 10 - Riemann sum

Folder: [`382lab10/`](382lab10/)

Integral of 2.5x^3 - 15.5x^2 + 20x + 15 on [-0.5, 5].

- The program never computed anything: it printed the answer as a hard-coded string (`74.1079`), the integral code was never called, and its strings lacked `\0`. Implemented the midpoint Riemann sum, doubling the number of rectangles until two sums differ by less than .001.

*Checked:* Prints `74.106585` with 320 rectangles; the exact value is 74.106771.

### Lab 11 - closest and farthest points

Folder: [`382lab11/`](382lab11/)

Floating-point distances between all pairs of points.

- When the first pair set both the maximum and the minimum, `j` was incremented twice and a pair was skipped (pair (0, 2) was never compared). Restructured the compare block.
- `data.s`: missing commas in the `.double` lists.

*Checked:* Correct pairs for the sample data, and for a variant where the skipped pair is the farthest.

### Lab 12 - read a number, print its square (system calls only)

Folder: [`382lab12/`](382lab12/)

- `read_write.s` loaded 8 bytes from a 1-byte buffer, wrote the digits into a 1-byte buffer, printed an extra NUL byte, and looped forever on input without a newline. Fixed all four.
- `stoint.s` (an earlier draft of the same program) also used `sub` instead of `msub` for the remainder; corrected the same way.

*Checked:* 12 -> 144, 0 -> 0, 99999 -> 9999800001, and input without a newline.

### gdb lab - debugging a dynamic array

Folder: [`gdb/`](gdb/)

A deliberately buggy dynamic array to fix with gdb.

- `remove_elem` read `data[count]`, one past the end; it should move the last element, `data[count - 1]`.
- `destr` now clears the pointer and capacity.

*Checked:* Test program runs clean under valgrind.

### Playlist - linked list of songs

Folder: [`playlist/`](playlist/)

Menu-driven playlist: add, remove, print songs.

- Did not compile (a misspelled function name, `strcmp` on pointers, `printf` with a missing argument).
- Added songs were never stored in their nodes and were appended through a NULL `tail`; removal compared ID strings with `==`. Rewrote the add/remove/print cases inside `ExecuteMenu`.
- A node was allocated on every menu choice and leaked; memory is now freed on exit.

*Checked:* Scripted add/remove/print session; valgrind clean.

### Lab 5 - C to assembly

Folder: [`382lab5/`](382lab5/)

A tiny C program and its generated assembly.

No changes were needed.

### Lab 8 - reverse engineering

Folder: [`382lab8/`](382lab8/)

`secret` is the provided binary to analyze.

No changes were needed.
