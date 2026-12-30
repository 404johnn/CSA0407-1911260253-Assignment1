#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 09: Compile & Run mem_hierarchy.c ==="
echo "$ gcc -std=c11 -Wall -Wextra -pthread mem_hierarchy.c -o mem_hierarchy"
gcc -std=c11 -Wall -Wextra -pthread mem_hierarchy.c -o mem_hierarchy
echo "$ ./mem_hierarchy"
./mem_hierarchy
echo ""
echo "=== Host CPU Cache Sizes ==="
lscpu | grep -i 'cache:' || true
