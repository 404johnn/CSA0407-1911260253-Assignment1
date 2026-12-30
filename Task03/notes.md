# Task 03 – Evaluate Operating-System Structures (4 Marks)

| Structure | Reliability | Performance | Ease of Updating | Examples |
| :--- | :--- | :--- | :--- | :--- |
| **Simple / Monolithic** | Low (driver bug crashes kernel) | High (direct function calls) | Low (often full rebuild/reboot) | Traditional Unix |
| **Layered** | High (clean boundaries) | Medium–Low (traversal overhead) | Medium | THE, experimental OSes |
| **Microkernel** | Very High (isolated servers) | Medium (IPC message passing) | High (restart/patch one server) | QNX, L4, Mach |
| **Modular (LKM)** | Medium–High | High (runs in kernel space) | High (load/unload live) | Linux |
| **Hybrid** | Medium–High | High | Medium–High | Windows, macOS |

## Selections & Evaluations

- **Train-Control Unit -> Microkernel (e.g., QNX):** Faulty display/sensor drivers crash only their isolated user-space server, never the emergency-brake scheduler.
- **Control-Room Server -> Modular Monolithic (Linux with LKMs):** High I/O and networking performance plus live module loading/patching inside a clustered architecture.
- **Other Systems:** Android pairs a modular Linux kernel with a sandboxed user-space framework for handhelds; FreeRTOS is a minimal RTOS kernel for small microcontroller endpoints.
- **Alternative Concept (Monolithic vs. Microkernel on Train-Control):** Monolithic uses one trap/syscall (`O(1)` low constant overhead); microkernel uses IPC message passing (extra context switches). Monolithic keeps all drivers inside privileged memory (larger TCB), so one faulty driver can panic the entire unit.
