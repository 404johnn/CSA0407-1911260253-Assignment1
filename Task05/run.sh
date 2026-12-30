#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 05: Compile & Run count_log.c ==="
echo "$ gcc -std=c11 -Wall -Wextra -pthread count_log.c -o count_log"
gcc -std=c11 -Wall -Wextra -pthread count_log.c -o count_log
echo "$ ./count_log"
./count_log
echo ""
echo "=== strace -e trace=openat,read,write,close ./count_log ==="
strace -e trace=openat,read,write,close ./count_log 2>&1 | tail -n 20
echo ""
echo "=== strace -c ./count_log ==="
strace -c ./count_log 2>&1
