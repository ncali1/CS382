# Project 1 - selection sort

Sorts a 64-bit integer array in place with selection sort and prints it.

## How to run

```bash
./compile.sh selection
```

## What was changed

- The sort did not work: it loaded from index values as if they were addresses, `swap` swapped a slot with itself, the loops exited through the wrong label, and the printing index was never reset. Rewrote it within the same `sort1`/`sort2`/`swap`/`printarray` structure.
- Size was 8 for a 9-element array.
- The stack pointer was moved by 8 bytes; ARM64 requires 16-byte alignment and real hardware faults (QEMU does not check). Now 16.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Prints `1 4 6 7 8 10 11 56 100` (printed the unsorted array before).

Part of [CS382](../README.md).
