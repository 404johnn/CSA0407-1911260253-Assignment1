#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 04: OS Services & Isolation Check ==="
echo "--- Current Process Identity (UID/GID isolation) ---"
id
echo "--- Linux Security Modules (LSM) ---"
cat /sys/kernel/security/lsm 2>/dev/null || echo "LSM sysfs not exposed"
echo ""
echo "--- Process Capability & Seccomp Status ---"
grep -E '^(Name|Uid|Gid|NoNewPrivs|Seccomp|CapEff):' /proc/self/status
echo "--- Virtual Address Space Mapping (sample) ---"
head -n 8 /proc/self/maps
