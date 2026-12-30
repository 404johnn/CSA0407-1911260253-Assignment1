# Task 06 – Evaluate Process Control System Calls (4 Marks)

- **Core Calls:** `fork()` duplicates the caller; `exec()` replaces the child's address space; `wait()`/`waitpid()` reaps exit status; `exit()` terminates the child. Separating `fork()` and `exec()` lets shells set up redirections, pipes, and signals between cloning and executing.
- **Why `fflush(stdout)` before `fork()`:** Prevents buffered parent stdout from being duplicated and printed twice.
- **Zombie vs. Orphan:** A zombie (`Z`) holds its PCB/exit-status slot until the parent calls `wait()`/`waitpid()`. An orphan is reparented to PID 1 (`init`/`systemd`), which reaps it automatically.
- **Alternative Concept (`posix_spawn()` / Threads vs. `fork()+exec()`):** `fork()` uses copy-on-write (`O(P)` page-table setup) with full isolation; `posix_spawn()` avoids CoW setup overhead; threads share memory (`O(1)` address-space cost) but sacrifice crash/security isolation.

## Expected Output

```
job A: exited with status 0
job B: exited with status 7
job C: killed by signal 9
```
