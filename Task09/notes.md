# Task 09 – Evaluate the Memory Hierarchy and I/O Systems (4 Marks)

- **Data Placement:** Brake-sensor readings -> registers/L1 cache & pinned RAM; Timetable look-ups -> RAM/CPU cache; Smart-card transactions -> RAM flushed durably to SSD/DB; CCTV recordings -> RAM DMA ring buffer to HDD/SSD/network storage.
- **I/O Method:** DMA suits CCTV recording (block transfers with one completion interrupt per block); interrupt-driven I/O suits low-rate sensors; programmed I/O suits tiny register reads.
- **Analysis (Case A):** The SSD miss penalty (`0.10 * 0.01 * 100,000 = 100 ns`) dominates (~90% of latency). Raising memory hit ratio by 0.1% cuts 10 ns (`100.800 ns` total), matching roughly a 1% cache hit ratio gain (`99.810 ns`).
- **Alternative Concept (Interrupt-Driven I/O vs. DMA for 2 GB Video):** 2 GB in 4-byte words requires `5 x 10^8` interrupts. At 2 us each, that is 1,000 seconds (~16.7 min) of pure CPU overhead, compared to a handful of DMA block interrupts.

## Expected Output

```
case A: cache 90.0%, memory 99.00% -> 110.800 ns
case B: cache 98.0%, memory 99.90% -> 4.978 ns
case C: cache 99.0%, memory 99.99% -> 2.090 ns
```
