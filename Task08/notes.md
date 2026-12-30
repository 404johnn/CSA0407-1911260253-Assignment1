# Task 08 – Evaluate CPU States and Protection (3 Marks)

- **Modes & Privileged Instructions:** A hardware mode bit (`1` = user, `0` = kernel) restricts privileged instructions (I/O, interrupt masking, page-table writes, `HLT`) to kernel mode.
- **Interrupts, Traps & Timer:** Hardware interrupts signal external events (brake sensor); traps enter the kernel synchronously; the timer interrupt guarantees the OS regains CPU control.
- **Memory Protection:** Base/limit registers or paging hardware (MMU) trap out-of-bounds accesses, isolating processes from each other and from the kernel.
- **Alternative Concept (5 ms Polling vs. Interrupts):** Polling wastes CPU cycles and power (`O(1/delta_t)` checks/sec) and adds up to 5 ms worst-case detection delay, whereas an interrupt achieves ~20 us latency with near-zero idle overhead.
