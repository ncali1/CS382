# gdb lab - debugging a dynamic array

A deliberately buggy dynamic array to fix with gdb.

## What was changed

- `remove_elem` read `data[count]`, one past the end; it should move the last element, `data[count - 1]`.
- `destr` now clears the pointer and capacity.

## How it was checked

Test program runs clean under valgrind.

Part of [CS382](../README.md).
