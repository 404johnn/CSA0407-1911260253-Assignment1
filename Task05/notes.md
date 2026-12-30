# Task 05 – Examine System Calls (4 Marks)

- **Categories:** Process control (`fork`, `exec`, `wait`), File management (`open`, `read`, `write`, `close`), Device management (`ioctl`), Information maintenance (`getpid`, `time`), Communication (`pipe`, `socket`), Protection (`chmod`, `chown`).
- **Step-by-step `read()` flow:**
  1. App calls libc wrapper `read(fd, buf, count)`
  2. Arguments placed in CPU registers (or memory block/stack on legacy ABIs)
  3. Software trap switches CPU from user mode to kernel mode
  4. Kernel validates `fd`/buffer and copies data
  5. Return value placed in register and CPU returns to user mode
- **Tracing:** `strace -c` summarizes call counts/time; `strace -e trace=read,write,openat` prints each matching call and return value.
- **Buffer Size Effect (69-byte file):** `buf[8]` -> 10 `read()` calls; `buf[64]` -> 3 calls; `buf[4096]` -> 2 calls (data + EOF).
- **Alternative Concept (`fopen`/`fgets` vs. raw `read()`):** Buffered stdio performs ~`ceil(n / 4096)` syscalls instead of `ceil(n / b)`, trading ~4 KB of extra user-space buffer memory per stream for drastically fewer kernel-mode transitions.

## Expected Output

`lines 5, bytes 69, read() calls 3` (64 bytes + 5 bytes + 0 EOF).
