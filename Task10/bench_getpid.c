#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <unistd.h>

int main(void)
{
    volatile pid_t pid = 0;
    for (long i = 0; i < 1000000L; i++) {
        pid = getpid();
    }
    printf("bench_getpid: 1,000,000 calls done (last pid=%ld)\n", (long)pid);
    return 0;
}
