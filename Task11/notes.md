# Task 11 – Recommend and Defend the Operating-System Plan (4 Marks)

| Environment | OS Type & Structure | Key Protection & I/O | Scalability (1 -> 5 Lines) |
| :--- | :--- | :--- | :--- |
| **Train-Control Unit** | Hard RTOS, Microkernel (QNX) | MMU isolation, interrupt-driven, watchdog | Identical per train (40 -> 130+) |
| **Control-Room Server** | Clustered Modular Linux | Active fail-over, RBAC, DMA | Add cluster nodes horizontally |
| **CCTV Analytics** | SMP Modular Linux | Isolated workers, DMA + RAID/SSD | Add SMP nodes per camera batch |
| **Ticket Kiosks** | Hardened Embedded Linux | AppArmor/SELinux, TLS, encrypted daemon | Centralized signed updates |
| **Staff Handhelds** | Mobile OS | MDM, app sandboxing, aggressive suspend | Standard fleet rollout |
| **Platform Displays** | Lean Embedded OS | Read-only rootfs, hardware watchdog | Pull-based pub/sub scaling |
| **Inter-Line Link** | Distributed Middleware / Linux | mTLS, signed messages, redundant links | Topic/partition scaling (5 lines) |

## Alternative Concept (One RTOS Family Everywhere)

Unifies the toolchain across 130 trains, but wastes RAM on small displays and creates a common-mode software defect risk where one flawed update hits train control, kiosks, and displays together.
