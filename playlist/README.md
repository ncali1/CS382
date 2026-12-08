# Playlist - linked list of songs

Menu-driven playlist: add, remove, print songs.

## What was changed

- Did not compile (a misspelled function name, `strcmp` on pointers, `printf` with a missing argument).
- Added songs were never stored in their nodes and were appended through a NULL `tail`; removal compared ID strings with `==`. Rewrote the add/remove/print cases inside `ExecuteMenu`.
- A node was allocated on every menu choice and leaked; memory is now freed on exit.

## How it was checked

Scripted add/remove/print session; valgrind clean.

Part of [CS382](../README.md).
