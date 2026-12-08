# Lab 11 - closest and farthest points

Floating-point distances between all pairs of points.

## What was changed

- When the first pair set both the maximum and the minimum, `j` was incremented twice and a pair was skipped (pair (0, 2) was never compared). Restructured the compare block.
- `data.s`: missing commas in the `.double` lists.
- Every assembly program that uses `printf` exits with the raw `exit` system call, which skips the C library's output buffer. Output appeared on a terminal but was lost whenever it was piped or redirected. Each program now calls `fflush(NULL)` before exiting.

## How it was checked

Correct pairs for the sample data, and for a variant where the skipped pair is the farthest.

Part of [CS382](../README.md).
