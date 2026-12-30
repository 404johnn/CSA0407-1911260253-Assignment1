#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 10: Compile & Run Syscall Benchmarks ==="

for sz in 8 64 4096; do
    echo "--- Compiling count_log_${sz} (BUF_SIZE=${sz}) ---"
    gcc -std=c11 -Wall -Wextra -pthread -DBUF_SIZE=${sz} count_log_buf.c -o "count_log_${sz}"
    ./count_log_${sz}
    echo "strace -c -e trace=read ./count_log_${sz}:"
    strace -c -e trace=read "./count_log_${sz}" 2>&1 | grep -E '^(% time|---|[[:space:]]*[0-9]|100\.00)'
    echo ""
done

echo "--- Compiling micro-benchmarks ---"
gcc -std=c11 -Wall -Wextra -pthread bench_getpid.c -o bench_getpid
gcc -std=c11 -Wall -Wextra -pthread bench_func.c -o bench_func
gcc -std=c11 -Wall -Wextra -pthread bench_fork.c -o bench_fork

echo ""
echo "--- time ./bench_getpid (1,000,000 getpid() calls) ---"
{ time -p ./bench_getpid; } 2>&1
echo ""
echo "--- time ./bench_func (1,000,000 C function calls) ---"
{ time -p ./bench_func; } 2>&1
echo ""
echo "--- time ./bench_fork (1,000 fork() + waitpid() calls) ---"
{ time -p ./bench_fork; } 2>&1
