# Lab 10 - Riemann sum

Integral of 2.5x^3 - 15.5x^2 + 20x + 15 on [-0.5, 5].

## What was changed

- The program never computed anything: it printed the answer as a hard-coded string (`74.1079`), the integral code was never called, and its strings lacked `\0`. Implemented the midpoint Riemann sum, doubling the number of rectangles until two sums differ by less than .001.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Prints `74.106585` with 320 rectangles; the exact value is 74.106771.

Part of [CS382](../README.md).
