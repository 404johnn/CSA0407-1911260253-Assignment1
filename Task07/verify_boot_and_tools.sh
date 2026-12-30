#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 07: System Programs & Boot Sequence Inspection ==="
echo "--- Key System Programs ---"
for cmd in cp ls ps top dmesg sed gcc python3 ld curl ssh systemd-analyze; do
    p=$(command -v "$cmd" 2>/dev/null || echo "missing")
    printf "  %-16s -> %s\n" "$cmd" "$p"
done
echo "--- PID 1 Process ---"
cat /proc/1/comm 2>/dev/null || echo "PID 1 comm unavailable"
echo "--- Kernel Command Line ---"
cat /proc/cmdline 2>/dev/null || echo "/proc/cmdline unavailable"
echo "--- Boot Timing (systemd-analyze) ---"
systemd-analyze 2>&1 | head -n 5 || true
echo "--- Kernel Ring Buffer (dmesg head) ---"
dmesg 2>&1 | head -n 5 || true
