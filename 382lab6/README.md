# Lab 6 - branches and loops

Array sum, if/else, and a counting loop.

## What was changed

- `if2.s`: the format string had no `\0`, so `printf` read past its end.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Outputs: 23, `Value of f: 8`, `Value of c: 3`, `Sum: 55`.

Part of [CS382](../README.md).
