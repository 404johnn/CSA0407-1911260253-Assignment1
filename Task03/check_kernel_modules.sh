#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 03: Linux Modular Kernel Inspection ==="
uname -a
echo "--- Loadable Kernel Modules (/proc/modules) ---"
if [ -r /proc/modules ]; then
    head -n 10 /proc/modules
    echo "Total loaded modules: $(wc -l < /proc/modules)"
else
    echo "/proc/modules not readable in this environment"
fi
echo "--- Kernel Module Tools ---"
for tool in lsmod modinfo insmod modprobe; do
    command -v "$tool" || echo "$tool: not installed"
done
