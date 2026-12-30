# CSA0407 – Operating Systems: Assignment 1 (CO1)

**Evaluate and Justify the Operating-System Design of a Smart Metro Rail Network**

## Student & Environment Details

| Field | Details |
| :--- | :--- |
| **Student Name** | Johnwesley A |
| **Register Number** | 1911260253 |
| **Department** | Computer Science and Engineering (CSE), Saveetha University |
| **Course / Assessment** | CSA04 / CSA0407 – Operating Systems, Assignment 1 (CO1, 50 Marks, Bloom's K5 – Evaluate) |
| **Submission Date** | December 30, 2026 |
| **GitHub Repository** | https://github.com/404johnn/CSA0407-1911260253-Assignment1 |
| **Linux Distribution & Version** | Ubuntu 24.04.5 LTS (Noble Numbat) — Kernel `Linux 6.18.65 x86_64` |
| **Compiler & Version** | `gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0` (`gcc 13`) |
| **Exact Compile Command** | `gcc -std=c11 -Wall -Wextra -pthread <source.c> -o <output>` |

---

## Repository Structure

Each task lives in its own folder (`Task01`–`Task12`) containing evaluation notes, C source files (where applicable), shell scripts, configuration files (`Dockerfile`, YAML), captured command outputs (`output.txt`), and terminal screenshots (`screenshot.png`):

```text
CSA0407-1911260253-Assignment1/
├── README.md
├── run_all.sh
├── Task01/   # Requirements evaluation (notes.md, requirements_summary.yaml, inspect_env.sh, output.txt, screenshot.png)
├── Task02/   # OS type selection (notes.md, os_selection.yaml, check_smp_info.sh, output.txt, screenshot.png)
├── Task03/   # OS structures (notes.md, os_structures.yaml, check_kernel_modules.sh, output.txt, screenshot.png)
├── Task04/   # OS services matrix (notes.md, os_services_matrix.yaml, check_isolation_services.sh, output.txt, screenshot.png)
├── Task05/   # System calls: count_log.c (notes.md, run.sh, output.txt, screenshot.png)
├── Task06/   # Process control: run_jobs.c (notes.md, run.sh, output.txt, screenshot.png)
├── Task07/   # System programs, design & boot (notes.md, verify_boot_and_tools.sh, output.txt, screenshot.png)
├── Task08/   # CPU states & protection (notes.md, check_cpu_protection.sh, output.txt, screenshot.png)
├── Task09/   # Memory hierarchy & I/O: mem_hierarchy.c (notes.md, run.sh, output.txt, screenshot.png)
├── Task10/   # Syscall benchmarks (count_log_buf.c, bench_getpid.c, bench_func.c, bench_fork.c, run.sh, notes.md, output.txt, screenshot.png)
├── Task11/   # Recommended OS plan (notes.md, os_plan.yaml, validate_yaml.sh, output.txt, screenshot.png)
└── Task12/   # Day-4 challenge: driverless & cloud (notes.md, Dockerfile, cloud_architecture.yaml, check_configs.sh, output.txt, screenshot.png)
```

---

## How to Build & Run

### Run Everything at Once

```bash
chmod +x run_all.sh
./run_all.sh
```

### Compile & Run Individual C Programs

#### Task 05 – System Calls (`Task05/count_log.c`)
```bash
cd Task05
gcc -std=c11 -Wall -Wextra -pthread count_log.c -o count_log
./count_log
strace -e trace=openat,read,write,close ./count_log
strace -c ./count_log
# Or run the helper script:
./run.sh
```

#### Task 06 – Process Control (`Task06/run_jobs.c`)
```bash
cd Task06
gcc -std=c11 -Wall -Wextra -pthread run_jobs.c -o run_jobs
./run_jobs
strace -f -c -e trace=clone,execve,wait4,kill ./run_jobs
# Or run the helper script:
./run.sh
```

#### Task 09 – Memory Hierarchy (`Task09/mem_hierarchy.c`)
```bash
cd Task09
gcc -std=c11 -Wall -Wextra -pthread mem_hierarchy.c -o mem_hierarchy
./mem_hierarchy
# Or run the helper script:
./run.sh
```

#### Task 10 – Measure and Compare Benchmarks (`Task10/`)
```bash
cd Task10
# Buffer-size read() comparison
gcc -std=c11 -Wall -Wextra -pthread -DBUF_SIZE=8    count_log_buf.c -o count_log_8
gcc -std=c11 -Wall -Wextra -pthread -DBUF_SIZE=64   count_log_buf.c -o count_log_64
gcc -std=c11 -Wall -Wextra -pthread -DBUF_SIZE=4096 count_log_buf.c -o count_log_4096
strace -c -e trace=read ./count_log_8
strace -c -e trace=read ./count_log_64
strace -c -e trace=read ./count_log_4096

# Micro-benchmarks
gcc -std=c11 -Wall -Wextra -pthread bench_getpid.c -o bench_getpid
gcc -std=c11 -Wall -Wextra -pthread bench_func.c   -o bench_func
gcc -std=c11 -Wall -Wextra -pthread bench_fork.c   -o bench_fork
time -p ./bench_getpid
time -p ./bench_func
time -p ./bench_fork
# Or run the helper script:
./run.sh
```

### Run Verification & Config Scripts (Tasks 01–04, 07–08, 11–12)

```bash
(cd Task01 && ./inspect_env.sh)
(cd Task02 && ./check_smp_info.sh)
(cd Task03 && ./check_kernel_modules.sh)
(cd Task04 && ./check_isolation_services.sh)
(cd Task07 && ./verify_boot_and_tools.sh)
(cd Task08 && ./check_cpu_protection.sh)
(cd Task11 && ./validate_yaml.sh)
(cd Task12 && ./check_configs.sh)
```

---

## Summary of Results by Task

| Task | Folder | Summary of Result |
| :--- | :--- | :--- |
| **Task 01** | [`Task01/`](./Task01) | Ranked requirements across all 7 metro environments; verified host OS (Ubuntu 24.04.5 LTS), 4 CPUs, 15 GiB RAM, and `gcc 13.3.0`. Output & screenshot captured. |
| **Task 02** | [`Task02/`](./Task02) | Selected Hard RTOS (train control), Clustered Fail-Over (control room), SMP (CCTV), Mobile OS (handhelds), Embedded/Hardened Linux (displays/kiosks), and Distributed Middleware (inter-line). Confirmed 4-core SMP host topology. |
| **Task 03** | [`Task03/`](./Task03) | Compared Monolithic, Layered, Microkernel, Modular (LKM), and Hybrid structures; recommended Microkernel (QNX) for train control and Modular Linux for control room. Checked kernel version (`6.18.65`); `/proc/modules` and `kmod` tools are not exposed in this environment. |
| **Task 04** | [`Task04/`](./Task04) | Built the OS services matrix (`os_services_matrix.yaml`), detailed train-control exclusions and kiosk PCI isolation; verified non-root UID (`1001`), zero effective capabilities, LSMs (`lockdown,capability`), and per-process virtual memory mappings. |
| **Task 05** | [`Task05/`](./Task05) | Compiled `count_log.c` cleanly (`0` warnings). Output: `lines 5, bytes 69, read() calls 3` (`64 + 5 + 0 EOF`). `strace -c` recorded `4` total `read()` calls (`3` app reads + `1` dynamic loader `read()` of `libc.so.6`). |
| **Task 06** | [`Task06/`](./Task06) | Compiled `run_jobs.c` cleanly. Output: `job A: exited with status 0`, `job B: exited with status 7`, `job C: killed by signal 9`. `strace -f` confirmed `3` `clone` and `3` `wait4` calls with full child reaping. |
| **Task 07** | [`Task07/`](./Task07) | Verified all key system programs (`cp`, `ls`, `ps`, `top`, `dmesg`, `sed`, `gcc`, `python3`, `ld`, `curl`, `ssh`, `systemd-analyze`), confirmed PID 1 is `systemd`, and captured boot timing (`2.083s kernel + 1.589s userspace = 3.672s`) and `dmesg` header. |
| **Task 08** | [`Task08/`](./Task08) | Documented dual-mode CPU protection, traps, timer interrupts, and MMU paging; confirmed host CPU protection flags (`apic lm nx pae pge pse smap smep tsc`), `4096`-byte page size, `/proc/interrupts`, and `tsc` clocksource. |
| **Task 09** | [`Task09/`](./Task09) | Compiled `mem_hierarchy.c` cleanly. Output: `case A: 110.800 ns`, `case B: 4.978 ns`, `case C: 2.090 ns`. Recorded host cache hierarchy (`L1d 96 KiB x2`, `L1i 64 KiB x2`, `L2 4 MiB x2`, `L3 260 MiB`). |
| **Task 10** | [`Task10/`](./Task10) | Verified `read()` scaling on 69-byte file: `buf=8` -> `10` app calls (`11` strace), `buf=64` -> `3` (`4`), `buf=4096` -> `2` (`3`). Measured `1,000,000` `getpid()` (`real 0.07s, user 0.03s, sys 0.04s`), `1,000,000` C calls (`0.00s`), and `1,000` `fork()+waitpid()` (`real 0.22s, user 0.09s, sys 0.13s`). |
| **Task 11** | [`Task11/`](./Task11) | Consolidated final OS plan across 1 -> 5 metro lines in `os_plan.yaml`; validated **6/6** YAML config files across the repository with `0` errors. |
| **Task 12** | [`Task12/`](./Task12) | Delivered driverless-train + cloud-ticketing redesign (`MODIFY & PARTIALLY REDESIGN`), hardened multi-stage `Dockerfile` (non-root `USER metro`, mTLS, read-only rootfs), and `cloud_architecture.yaml` separating air-gapped rail control from public cloud analytics; all **5/5** security hardening checks passed. |

---

*Note: All C programs were compiled on Ubuntu 24.04.5 LTS with `gcc -std=c11 -Wall -Wextra -pthread` with zero warnings and zero errors. Screenshots in each folder were captured directly from the executed command outputs.*
