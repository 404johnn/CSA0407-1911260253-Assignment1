#include <stdio.h>

#if defined(__GNUC__)
__attribute__((noinline))
#endif
static long dummy_func(long x)
{
    return x + 1;
}

int main(void)
{
    volatile long acc = 0;
    for (long i = 0; i < 1000000L; i++) {
        acc = dummy_func(acc);
    }
    printf("bench_func: 1,000,000 calls done (acc=%ld)\n", (long)acc);
    return 0;
}
