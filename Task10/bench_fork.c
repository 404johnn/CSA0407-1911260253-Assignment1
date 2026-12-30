#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main(void)
{
    for (int i = 0; i < 1000; i++) {
        fflush(stdout);
        pid_t pid = fork();
        if (pid < 0) {
            perror("fork");
            exit(1);
        }
        if (pid == 0) {
            _exit(0);
        }
        if (waitpid(pid, NULL, 0) < 0) {
            perror("waitpid");
            exit(1);
        }
    }
    printf("bench_fork: 1,000 fork()+waitpid() calls done\n");
    return 0;
}
