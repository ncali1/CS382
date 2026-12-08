# Lab 7 - recursive maximum

Recursive max of an array.

## What was changed

No changes were needed.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Prints `Max value of array: 10`.

Part of [CS382](../README.md).
