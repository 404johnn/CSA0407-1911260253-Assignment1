# Task 02 – Judge the Type of Operating System for Each Environment (3 Marks)

| Environment | Selected OS Type | Rejected Alternatives & Why |
| :--- | :--- | :--- |
| **Train-Control Unit** | Hard Real-Time Embedded OS | Desktop/General-purpose (unbounded jitter); Soft RTOS (misses safety deadline guarantees). |
| **Platform Displays** | Embedded OS (Soft RTOS / stripped Linux) | Full Desktop OS (bloated, slow reboot recovery, unnecessary attack surface). |
| **Ticket-Vending Kiosks** | Hardened Embedded OS (Linux kiosk) | Unmanaged Desktop OS (excessive services, wider PCI attack surface). |
| **Staff Handhelds** | Handheld / Mobile OS | Desktop OS (poor battery management, missing suspend/radio power scaling). |
| **Control-Room Server** | Clustered OS with Fail-Over | Standalone Desktop/Single Server (single point of failure; reboots drop the line). |
| **CCTV Analytics Server** | Multiprocessor OS (SMP) | Asymmetric MP (bottlenecks one scheduler CPU); Single-core embedded (cannot sustain 600–2,400 feeds). |
| **Inter-Line Data Link** | Distributed OS / Message Middleware | Standalone server (cannot coordinate 3–5 independent metro lines and traffic authority). |

## Key Evaluations

- **SMP vs. AMP for CCTV:** Symmetric Multiprocessing (SMP) lets all CPUs share memory and dynamically pull video-frame tasks from a common queue, maximizing throughput from 600 to 2,400 feeds. AMP risks stalling under imbalanced camera bursts.
- **Clustered Fail-Over for Control Room:** Heartbeat monitoring and replicated state enable automatic switchover within seconds during node failure or rolling kernel updates.
- **Alternative Concept (Single Mainframe vs. Cluster):** A mainframe offers high MTBF yet remains a single point of failure for site outages or full OS upgrades; a cluster provides seconds-level fail-over. Adding `p` cluster nodes scales throughput roughly `O(p)` and aggregate RAM `O(p)` without vertical hardware ceilings.
