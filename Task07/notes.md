# Task 07 – Evaluate System Programs, System Design and Implementation (4 Marks)

- **System Program Categories:**
  - File management: `cp`, `ls`
  - Status info: `ps`, `top`, `dmesg`
  - File modification: `sed`, `nano`
  - Language support: `gcc`, `python3`
  - Program loading: `ld`
  - Communications: `ssh`, `curl`
  - Background services: `systemd`, `cron`
- **Policy vs. Mechanism:**
  - **CPU Scheduling:** Mechanism = timer interrupt + context switch; Policy = priority / EDF / round-robin rule.
  - **Memory Protection:** Mechanism = MMU page tables; Policy = read / write / execute permissions.
- **Implementation Languages:** C (or Rust for new safety-critical modules) for the train-control OS; C/C++/Rust for the control-room OS.
- **Boot Sequence:** Power-On -> Firmware (BIOS/UEFI) -> Boot Loader (GRUB) -> Kernel Init -> PID 1 (`systemd`). Verify on Linux with `dmesg` and `systemd-analyze`; LKMs extend the kernel live via `insmod`/`modprobe`.
- **Alternative Concept (Pure Assembly vs. C):** Assembly yields minimal code size and marginal cycle savings, but destroys portability and sharply increases debugging effort and defect risk.
