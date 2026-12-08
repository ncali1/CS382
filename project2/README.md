# Project 2 - bisection root finder

Finds a root of a polynomial with the bisection method, evaluating it with Horner's method.

## How to run

```bash
./compile.sh bisection
```

## What was changed

- The file was unfinished: it did not assemble (an `fmul` with no operands), had no `_start`, and the interval was [0, 0]. Completed it using the same `bisection_method`/`horner_method`/`bisection` layout, with the interval [-1, 1].
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Prints `Root: -0.105469`; the true root is -0.1019, within the 0.01 tolerance.

Part of [CS382](../README.md).
