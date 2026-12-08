# Lab 12 - read a number, print its square (system calls only)

## What was changed

- `read_write.s` loaded 8 bytes from a 1-byte buffer, wrote the digits into a 1-byte buffer, printed an extra NUL byte, and looped forever on input without a newline. Fixed all four.
- `stoint.s` (an earlier draft of the same program) also used `sub` instead of `msub` for the remainder; corrected the same way.

## How it was checked

12 -> 144, 0 -> 0, 99999 -> 9999800001, and input without a newline.

Part of [CS382](../README.md).
