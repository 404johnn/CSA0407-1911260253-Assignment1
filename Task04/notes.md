# Task 04 – Evaluate the Services an Operating System Must Provide (4 Marks)

| OS Service | Train Control | Control Room | Kiosks | Handhelds | Displays | CCTV |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **User Interface (GUI)** | Exclude | Include | Include | Include | Minimal | Minimal |
| **Program Execution** | Include | Include | Include | Include | Include | Include |
| **I/O Operations** | Include | Include | Include | Include | Include | Include |
| **File Systems** | Minimal / RO | Include | Include | Include | Minimal | Include |
| **Communications** | Include | Include | Include | Include | Include | Include |
| **Error Detection** | Include | Include | Include | Include | Include | Include |
| **Resource Allocation** | Include (RT) | Include | Include | Include | Minimal | Include |
| **Accounting / Logging** | Minimal | Include | Include | Minimal | Minimal | Include |
| **Protection & Security** | Include | Include | Include | Include | Include | Include |

## Key Evaluations

- **Removed from Train-Control Unit:** Rich desktop GUI, printing/spooling, general writable user file systems, indexing, and non-essential network services—reducing memory footprint, boot time, and attack surface.
- **Kiosk Card-Payment Isolation:** Hardware-enforced virtual address spaces (paging), separate unprivileged UIDs, restricted IPC, mandatory access control (SELinux/AppArmor), and encrypted payment-daemon memory prevent other processes from reading card data.
- **Alternative Concept (Full Desktop OS on Kiosks):** Extra daemons consume hundreds of MB to several GB of RAM/storage, lengthen power-cut recovery time, and scale security patching linearly `O(S)` with enabled services.
