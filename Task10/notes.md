# Task 10 – Measure and Compare (4 Marks)

## Measured Output on This Environment (Ubuntu 24.04.5 LTS, gcc 13.3.0, Linux 6.18.65 x86_64)

| Experiment | Command / Method | Measured Output (This Machine) | Observation |
| :--- | :--- | :--- | :--- |
| **Line counter (`buf = 8`)** | `strace -c -e trace=read ./count_log_8` | App: `10` `read()` calls (`69 B` file); `strace` total: `11` | Matches `ceil(69/8) + 1 EOF = 10` (+1 dynamic loader `read()` for `libc.so.6`). |
| **Line counter (`buf = 64`)** | `strace -c -e trace=read ./count_log_64` | App: `3` `read()` calls (`69 B` file); `strace` total: `4` | Matches `ceil(69/64) + 1 EOF = 3` (+1 dynamic loader `read()`). |
| **Line counter (`buf = 4096`)** | `strace -c -e trace=read ./count_log_4096` | App: `2` `read()` calls (`69 B` file); `strace` total: `3` | Single data read + 1 EOF call (+1 dynamic loader `read()`). |
| **1,000,000 `getpid()`** | `time -p ./bench_getpid` | `real 0.07s` \| `user 0.03s` \| `sys 0.04s` | Kernel-mode (`sys`) time dominates due to trap/mode switches. |
| **1,000,000 C func calls** | `time -p ./bench_func` | `real 0.00s` \| `user 0.00s` \| `sys 0.00s` | Stays strictly in user mode; zero syscall overhead. |
| **1,000 `fork()` + `waitpid()`** | `time -p ./bench_fork` | `real 0.22s` \| `user 0.09s` \| `sys 0.13s` | Dominated by `sys` time for page-table setup and teardown. |

> **Note:** Exact wall-clock timings vary across hardware (the assignment reference sheet recorded `0.042s` for `getpid()`, `0.003s` for C function calls, and `0.312s` for `fork()+wait()`), while the relative cost ordering (`func << getpid << fork+wait`) and exact `read()` counts match identically.

## Alternative Concept (vDSO vs. Real System Call)

Calls served via vDSO (e.g., `clock_gettime`, `gettimeofday`) run in nanoseconds with 0 kernel-mode switches. Calls mutating kernel state or touching hardware (`read`, `write`, `fork`, `open`) cannot use vDSO.
