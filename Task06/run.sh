#!/usr/bin/env bash
set -euo pipefail
echo "=== Task 06: Compile & Run run_jobs.c ==="
echo "$ gcc -std=c11 -Wall -Wextra -pthread run_jobs.c -o run_jobs"
gcc -std=c11 -Wall -Wextra -pthread run_jobs.c -o run_jobs
echo "$ ./run_jobs"
./run_jobs
echo ""
echo "=== strace -f -e trace=clone,execve,wait4,kill ./run_jobs (summary) ==="
strace -f -c -e trace=clone,execve,wait4,kill ./run_jobs 2>&1
