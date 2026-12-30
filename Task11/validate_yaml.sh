#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 11: Validate Repository YAML Configurations ==="
python3 - <<'PY'
import glob, os, sys

files = sorted(glob.glob("../*/*.yaml"))
if not files:
    print("No YAML files found!")
    sys.exit(1)

ok = 0
for path in files:
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()
    errors = []
    for idx, line in enumerate(lines, 1):
        if "\t" in line:
            errors.append(f"line {idx}: tab indentation found")
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if stripped.startswith("- "):
            continue
        if ":" not in stripped:
            errors.append(f"line {idx}: missing ':' -> {stripped}")
    status = "OK" if not errors else "FAIL"
    print(f"  [{status}] {path} ({len(lines)} lines)")
    for e in errors:
        print(f"         {e}")
    if not errors:
        ok += 1

print(f"\nValidated {ok}/{len(files)} YAML configuration files successfully.")
sys.exit(0 if ok == len(files) else 1)
PY
