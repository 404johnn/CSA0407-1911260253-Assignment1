#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 08: CPU Protection, Modes & Interrupts Check ==="
echo "--- CPU Protection & Virtualization Flags ---"
grep -m1 '^flags' /proc/cpuinfo | tr ' ' '\n' | grep -E '^(nx|pae|lm|smep|smap|pse|pge|tsc|apic)$' | sort -u | tr '\n' ' '
echo ""
echo "--- Page Size (MMU paging unit) ---"
echo "PAGE_SIZE: $(getconf PAGE_SIZE) bytes"
echo "--- Hardware Interrupt Snapshot (/proc/interrupts) ---"
head -n 10 /proc/interrupts 2>/dev/null || echo "/proc/interrupts unavailable"
echo "--- Timer Clocksource ---"
cat /sys/devices/system/clocksource/clocksource0/current_clocksource 2>/dev/null || echo "clocksource sysfs unavailable"
