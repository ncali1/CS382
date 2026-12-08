# Lab 9 - binary search

Reads a number with `scanf` and binary-searches a sorted array.

## How to run

```bash
./compile.sh binsearch   # then type a number
```

## What was changed

- The number read was put in `x1` but the search compared against `x21`, which was never set.
- The branches were swapped: when the middle element was too big it still moved `right`, and the other branch returned from the function instead of continuing.
- The "not found" message printed a garbage value instead of the number.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Finds 1, 7, 56, 100 at the right indexes; reports 0 and 5 as not found.

Part of [CS382](../README.md).
