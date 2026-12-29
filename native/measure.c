/* SPDX-License-Identifier: MIT
 * measure: run one command and record what it cost.
 *
 *   measure [-t SECONDS] -o FILE -- PROGRAM [ARGS...]
 *
 * The child's stdin/stdout/stderr are passed through untouched. FILE receives one
 * JSON object: wall time (CLOCK_MONOTONIC), user/system CPU time and peak RSS
 * (wait4), exit status, terminating signal, and whether the timeout fired.
 * The child gets its own process group so a timeout kills everything it started.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/resource.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t child_pid = 0;
static volatile sig_atomic_t timed_out = 0;
static volatile sig_atomic_t interrupted = 0;

static void on_signal(int sig) {
    if (sig == SIGALRM) timed_out = 1;
    else interrupted = sig;
    if (child_pid > 0) kill(-(pid_t)child_pid, SIGKILL);
}

static int usage(void) {
    fputs("usage: measure [-t SECONDS] -o FILE -- PROGRAM [ARGS...]\n", stderr);
    return 2;
}

int main(int argc, char **argv) {
    double timeout = 0.0;
    const char *out = NULL;
    int i = 1;

    for (; i < argc; i++) {
        if (strcmp(argv[i], "--") == 0) { i++; break; }
        if (strcmp(argv[i], "-o") == 0 && i + 1 < argc) out = argv[++i];
        else if (strcmp(argv[i], "-t") == 0 && i + 1 < argc) {
            char *end;
            timeout = strtod(argv[++i], &end);
            if (*end != '\0' || !(timeout >= 0.0 && timeout <= 1e6)) return usage();
        } else return usage();
    }
    if (out == NULL || i >= argc) return usage();

    struct sigaction sa;
    memset(&sa, 0, sizeof sa);
    sa.sa_handler = on_signal;
    sigaction(SIGALRM, &sa, NULL);
    sigaction(SIGINT, &sa, NULL);
    sigaction(SIGTERM, &sa, NULL);

    /* exec failures are reported through a close-on-exec pipe */
    int err_pipe[2];
    if (pipe2(err_pipe, O_CLOEXEC) != 0) { perror("measure: pipe"); return 2; }

    struct timespec start, end;
    clock_gettime(CLOCK_MONOTONIC, &start);
    pid_t pid = fork();
    if (pid < 0) { perror("measure: fork"); return 2; }
    if (pid == 0) {
        setpgid(0, 0);
        execvp(argv[i], argv + i);
        int e = errno;
        if (write(err_pipe[1], &e, sizeof e) != (ssize_t)sizeof e) _exit(126);
        _exit(127);
    }
    setpgid(pid, pid);
    child_pid = pid;
    close(err_pipe[1]);

    if (timeout > 0.0) {
        struct itimerval it;
        memset(&it, 0, sizeof it);
        it.it_value.tv_sec = (time_t)timeout;
        it.it_value.tv_usec = (suseconds_t)((timeout - (double)(time_t)timeout) * 1e6);
        if (it.it_value.tv_sec == 0 && it.it_value.tv_usec == 0) it.it_value.tv_usec = 1;
        setitimer(ITIMER_REAL, &it, NULL);
    }

    int status = 0;
    struct rusage ru;
    while (wait4(pid, &status, 0, &ru) < 0) {
        if (errno != EINTR) { perror("measure: wait4"); return 2; }
    }
    clock_gettime(CLOCK_MONOTONIC, &end);
    kill(-pid, SIGKILL); /* stragglers in the group */

    int exec_errno = 0;
    if (read(err_pipe[0], &exec_errno, sizeof exec_errno) == (ssize_t)sizeof exec_errno) {
        fprintf(stderr, "measure: cannot run %s: %s\n", argv[i], strerror(exec_errno));
        return 127;
    }
    if (interrupted) return 128 + interrupted;

    long long wall = (long long)(end.tv_sec - start.tv_sec) * 1000000000LL + (end.tv_nsec - start.tv_nsec);
    long long user = (long long)ru.ru_utime.tv_sec * 1000000LL + ru.ru_utime.tv_usec;
    long long sys = (long long)ru.ru_stime.tv_sec * 1000000LL + ru.ru_stime.tv_usec;

    FILE *f = fopen(out, "w");
    if (f == NULL) { perror("measure: open result file"); return 2; }
    fprintf(f, "{\"wall_ns\": %lld, \"user_us\": %lld, \"sys_us\": %lld, \"maxrss_kb\": %ld, "
               "\"exit\": %d, \"signal\": %d, \"timeout\": %s}\n",
            wall, user, sys, ru.ru_maxrss,
            WIFEXITED(status) ? WEXITSTATUS(status) : -1,
            WIFSIGNALED(status) ? WTERMSIG(status) : 0,
            timed_out ? "true" : "false");
    if (fclose(f) != 0) { perror("measure: write result file"); return 2; }
    return 0;
}
