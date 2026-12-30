# Task 01 – Evaluate the Requirements of Each Computing Environment (4 Marks)

## 1.1 Ranked Requirements & Justifications (1 = Most Critical, 5 = Least Critical)

| Environment | Ranked Requirements | Justification |
| :--- | :--- | :--- |
| **On-board Train-Control Unit** | 1. Response time (<= 5 ms brake)<br>2. Reliability / fault tolerance<br>3. Security / integrity<br>4. Throughput<br>5. Battery / power hold-up | Missing a 5 ms hazard deadline risks collision; deterministic scheduling and isolation outrank bulk throughput. Vehicle bus/UPS power reduces battery criticality. |
| **Control-Room Server** | 1. Reliability / zero-downtime HA<br>2. Security & auditability<br>3. Response time (real-time telemetry)<br>4. Throughput<br>5. Battery (datacenter UPS) | Holds live timetables, train positions, and fare records; reboot-requiring updates halt operations. |
| **Inter-Line Data Link** | 1. Security / authenticity<br>2. Reliability / delivery guarantees<br>3. Response time (handoffs)<br>4. Throughput<br>5. Battery | Protects cross-line signaling and traffic-authority feeds from spoofing while keeping handoff latency bounded across 1 -> 3 -> 5 lines. |
| **CCTV Analytics Server** | 1. Throughput (600 -> 2,400 streams)<br>2. Reliability / graceful degradation<br>3. Security<br>4. Response time (soft real-time)<br>5. Battery | Multi-core video ingest dominates; occasional frame drops are safer than missed brake deadlines. |
| **Ticket-Vending Kiosks** | 1. Security (card/PCI isolation)<br>2. Reliability / recovery<br>3. Response time (touch UI)<br>4. Throughput<br>5. Battery (mains-powered) | Card payment data requires strict process isolation and encrypted transport. |
| **Staff Handhelds** | 1. Battery (>= 10-hour shift)<br>2. Reliability<br>3. Security (MDM/auth)<br>4. Response time (interactive)<br>5. Throughput | Field staff lose coordination if devices die mid-shift; aggressive power states are mandatory. |
| **Platform Displays** | 1. Reliability / watchdog recovery<br>2. Response time (arrival updates)<br>3. Security (anti-spoofing)<br>4. Throughput<br>5. Battery (mains-powered) | Stale boards cause crowding; lower safety criticality than train control. |

## 1.2 Conflicting Requirements, Safety Criticality & Lessons from OS History

- **Conflicts:** Deterministic latency vs. background services (jitter risks missing 5 ms); continuous availability vs. OS patching (reboots break "never stop"); high video throughput vs. power/thermal limits; cross-line connectivity vs. attack surface.
- **Safety-Critical Requirements:** Train-control brake response (primary), control-room state integrity (primary), authenticated inter-line signaling (primary), and CCTV/display alerts (secondary).
- **OS History Lessons:** Batch suits offline fare reconciliation; multiprogramming/time-sharing serve interactive kiosks and consoles when isolated from control loops; PC desktops offer rich UIs but unsafe background defaults; mobile power states guide handhelds; distributed systems enable scaling from 1 line to 5 interchanging lines.

## 1.3 Alternative Concept & Complexity Analysis (Single General-Purpose Desktop OS Everywhere)

- **Worst-Case Brake Latency (Time):** Shifts from a bounded deadline (`O(1)` priority ceiling, <= 5 ms) to unbounded scheduling delay due to background indexing, paging, or update locks.
- **Memory Footprint (Space):** Every device carries high fixed overhead (`M_desktop >> M_embedded`), inflating hardware costs across 40–130 trains and hundreds of kiosks/displays.
- **Administration (Ops Complexity):** One image simplifies initial setup, but creates an `O(N)` correlated outage risk—a single faulty update can disrupt brakes, servers, and kiosks simultaneously.
