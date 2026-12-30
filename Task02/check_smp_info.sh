#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 02: SMP Topology Inspection ==="
echo "Online CPUs (nproc): $(nproc)"
lscpu | grep -E '^(Architecture|CPU\(s\)|Model name|Thread\(s\) per core|Core\(s\) per socket|Socket\(s\)|On-line CPU\(s\) list):' || true
echo "--- Kernel SMP Check ---"
uname -v
