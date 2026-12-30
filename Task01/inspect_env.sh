#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 01: Host Environment Inspection ==="
echo "--- OS Release ---"
grep -E '^(PRETTY_NAME|VERSION|ID)=' /etc/os-release
echo "--- Kernel ---"
uname -srmo
echo "--- CPU & Memory ---"
echo "CPU Cores: $(nproc)"
free -h | awk 'NR<=2{print}'
echo "--- Compiler ---"
gcc --version | head -n 1
