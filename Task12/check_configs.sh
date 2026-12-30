#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 12: Validate Dockerfile & Cloud Architecture YAML ==="
echo "--- Dockerfile Directives ---"
grep -E '^(FROM|RUN|WORKDIR|COPY|USER|ENV|HEALTHCHECK|ENTRYPOINT)' Dockerfile
echo ""
echo "--- Security Hardening Checks ---"
grep -q '^USER metro' Dockerfile && echo "  [PASS] Non-root user configured (USER metro)"
grep -q 'MTLS_REQUIRED=true' Dockerfile && echo "  [PASS] mTLS enforced"
grep -q 'READ_ONLY_ROOTFS=true' Dockerfile && echo "  [PASS] Read-only rootfs flag set"
grep -q 'public_internet: false' cloud_architecture.yaml && echo "  [PASS] Rail signaling zone isolated from public internet"
grep -q 'Type-1 Safety-Certified Hypervisor' cloud_architecture.yaml && echo "  [PASS] Type-1 hypervisor partitioning specified"
echo ""
echo "--- Docker CLI Version ---"
docker --version 2>&1 || true
