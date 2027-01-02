#include "raft_host_log.h"

#include <android/log.h>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <unwind.h>
#include <signal.h>
#include <sys/types.h>

#define RAFT_LOG_TAG "RaftMono64Host"
#define RAFT_LOG_RING_SIZE (256u * 1024u)
#define RAFT_LOG_LINE_SIZE 4096u

static char g_ring[RAFT_LOG_RING_SIZE];
static size_t g_ring_len = 0;
static int g_internal_fd = -1;
static int g_external_fd = -1;
static volatile sig_atomic_t g_crash_handler_installed = 0;

static void write_all_fd(int fd, const char *data, size_t length) {
    if (fd < 0 || data == NULL || length == 0) return;
    size_t off = 0;
    while (off < length) {
        ssize_t n = write(fd, data + off, length - off);
        if (n > 0) {
            off += (size_t)n;
        } else if (n < 0 && errno == EINTR) {
            continue;
        } else {
            break;
        }
    }
}

static void fsync_best_effort(int fd) {
    if (fd >= 0) fsync(fd);
}

static void append_ring(const char *data, size_t length) {
    if (data == NULL || length == 0) return;

    if (length >= RAFT_LOG_RING_SIZE - 1) {
        size_t start = length - (RAFT_LOG_RING_SIZE - 1);
        memcpy(g_ring, data + start, RAFT_LOG_RING_SIZE - 1);
        g_ring_len = RAFT_LOG_RING_SIZE - 1;
        g_ring[g_ring_len] = 0;
        return;
    }

    if (g_ring_len + length >= RAFT_LOG_RING_SIZE) {
        size_t keep = RAFT_LOG_RING_SIZE - 1 - length;
        if (keep > g_ring_len) keep = g_ring_len;
        memmove(g_ring, g_ring + g_ring_len - keep, keep);
        g_ring_len = keep;
    }

    memcpy(g_ring + g_ring_len, data, length);
    g_ring_len += length;
    g_ring[g_ring_len] = 0;
}

static void write_sinks(const char *line, size_t length) {
    write_all_fd(g_internal_fd, line, length);
    write_all_fd(g_external_fd, line, length);
    fsync_best_effort(g_internal_fd);
    fsync_best_effort(g_external_fd);
    __android_log_write(ANDROID_LOG_INFO, RAFT_LOG_TAG, line);
}

void raft_log_write(const char *data, size_t length) {
    if (data == NULL || length == 0) return;
    append_ring(data, length);
    write_sinks(data, length);
}

void raft_logf(const char *fmt, ...) {
    char line[RAFT_LOG_LINE_SIZE];
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(line, sizeof(line) - 1, fmt, ap);
    va_end(ap);

    if (n < 0) {
        static const char failed[] = "raft_logf formatting failed\n";
        raft_log_write(failed, sizeof(failed) - 1);
        return;
    }

    size_t len = (size_t)n;
    if (len >= sizeof(line) - 1) len = sizeof(line) - 1;
    line[len] = 0;

    /* callers historically passed complete lines without a newline */
    if (len == 0 || line[len - 1] != '\n') {
        if (len + 1 < sizeof(line)) {
            line[len++] = '\n';
            line[len] = 0;
        }
    }

    raft_log_write(line, len);
}

const char *raft_log_buffer(void) {
    g_ring[g_ring_len] = 0;
    return g_ring;
}

static int open_log_fd(const char *path) {
    if (path == NULL || path[0] == 0) return -1;
    return open(path, O_WRONLY | O_CREAT | O_APPEND | O_CLOEXEC, 0600);
}

static void log_module_base(const char *label, void *symbol) {
    Dl_info info;
    memset(&info, 0, sizeof(info));
    if (dladdr(symbol, &info) != 0) {
        raft_logf("LOG_MODULE %s base=%p path=%s",
                  label, info.dli_fbase,
                  info.dli_fname ? info.dli_fname : "(unknown)");
    } else {
        raft_logf("LOG_MODULE %s dladdr failed", label);
    }
}

void raft_log_init(const char *internal_path, const char *external_path) {
    if (g_internal_fd < 0) g_internal_fd = open_log_fd(internal_path);
    if (g_external_fd < 0) g_external_fd = open_log_fd(external_path);

    struct timespec ts;
    struct tm tmv;
    char time_buf[64];
    clock_gettime(CLOCK_REALTIME, &ts);
    localtime_r(&ts.tv_sec, &tmv);
    strftime(time_buf, sizeof(time_buf), "%Y-%m-%d %H:%M:%S", &tmv);

    raft_logf("");
    raft_logf("=== RaftMono64 native logger start %s.%03ld pid=%d ===",
              time_buf, ts.tv_nsec / 1000000L, (int)getpid());
    raft_logf("LOG_FD internal=%d external=%d", g_internal_fd, g_external_fd);
    if (internal_path) raft_logf("LOG_INTERNAL_NATIVE=%s", internal_path);
    if (external_path) raft_logf("LOG_EXTERNAL_NATIVE=%s", external_path);
    log_module_base("libraftmonohost", (void *)&raft_log_init);

    raft_log_install_crash_handler();
}

void raft_log_redirect_stdio(const char *stdio_path) {
    if (stdio_path == NULL) return;
    int fd = open(stdio_path, O_WRONLY | O_CREAT | O_APPEND | O_CLOEXEC, 0600);
    if (fd < 0) {
        raft_logf("STDIO_REDIRECT_OPEN_FAIL path=%s", stdio_path);
        return;
    }

    fflush(stdout);
    fflush(stderr);
    if (dup2(fd, STDOUT_FILENO) >= 0) {
        raft_logf("STDOUT_REDIRECTED=%s", stdio_path);
    } else {
        raft_logf("STDOUT_REDIRECT_FAIL");
    }
    if (dup2(fd, STDERR_FILENO) >= 0) {
        raft_logf("STDERR_REDIRECTED=%s", stdio_path);
    } else {
        raft_logf("STDERR_REDIRECT_FAIL");
    }
    close(fd);
}

static void crash_write(int fd, const char *s) {
    if (fd < 0 || s == NULL) return;
    size_t len = strlen(s);
    size_t off = 0;
    while (off < len) {
        ssize_t n = write(fd, s + off, len - off);
        if (n <= 0) break;
        off += (size_t)n;
    }
}

static void crash_write_hex(int fd, uintptr_t value) {
    static const char digits[] = "0123456789abcdef";
    char buf[2 + sizeof(uintptr_t) * 2 + 2];
    int pos = 0;
    buf[pos++] = '0';
    buf[pos++] = 'x';
    for (int i = (int)sizeof(uintptr_t) * 2 - 1; i >= 0; --i) {
        buf[pos++] = digits[(value >> (i * 4)) & 0xfu];
    }
    buf[pos++] = '\n';
    write_all_fd(fd, buf, (size_t)pos);
}

struct crash_unwind_state {
    int fd;
    int count;
};

static _Unwind_Reason_Code crash_unwind_callback(struct _Unwind_Context *ctx, void *arg) {
    struct crash_unwind_state *st = (struct crash_unwind_state *)arg;
    if (st == NULL || st->count >= 48) return _URC_END_OF_STACK;

    uintptr_t pc = (uintptr_t)_Unwind_GetIP(ctx);
    if (pc == 0) return _URC_NO_REASON;

    crash_write(st->fd, "CRASH_PC ");
    crash_write_hex(st->fd, pc);
    st->count++;
    return _URC_NO_REASON;
}

static struct sigaction g_old_segv;
static struct sigaction g_old_abrt;
static struct sigaction g_old_bus;
static struct sigaction g_old_ill;
static struct sigaction g_old_fpe;

static void crash_handler(int sig, siginfo_t *info, void *context) {
    (void)context;

    static const char banner[] = "\n=== NATIVE_CRASH_BEGIN ===\n";
    write_all_fd(g_internal_fd, banner, sizeof(banner) - 1);
    write_all_fd(g_external_fd, banner, sizeof(banner) - 1);

    char msg[160];
    int n = snprintf(msg, sizeof(msg),
                     "NATIVE_CRASH signal=%d code=%d fault_addr=%p\n",
                     sig, info ? info->si_code : 0,
                     info ? info->si_addr : NULL);
    if (n > 0) {
        write_all_fd(g_internal_fd, msg, (size_t)n);
        write_all_fd(g_external_fd, msg, (size_t)n);
    }

    fsync_best_effort(g_internal_fd);
    fsync_best_effort(g_external_fd);

    struct crash_unwind_state st = { g_internal_fd, 0 };
    crash_write(g_internal_fd, "CRASH_BACKTRACE_BEGIN\n");
    fsync_best_effort(g_internal_fd);
    _Unwind_Backtrace(crash_unwind_callback, &st);
    crash_write(g_internal_fd, "CRASH_BACKTRACE_END\n");

    fsync_best_effort(g_internal_fd);
    fsync_best_effort(g_external_fd);

    struct sigaction *old = NULL;
    if (sig == SIGSEGV) old = &g_old_segv;
    else if (sig == SIGABRT) old = &g_old_abrt;
    else if (sig == SIGBUS) old = &g_old_bus;
    else if (sig == SIGILL) old = &g_old_ill;
    else if (sig == SIGFPE) old = &g_old_fpe;

    if (old != NULL && old->sa_handler != NULL) {
        sigaction(sig, old, NULL);
    } else {
        signal(sig, SIG_DFL);
    }
    raise(sig);
}

static void install_one(int sig, struct sigaction *old) {
    struct sigaction act;
    memset(&act, 0, sizeof(act));
    act.sa_sigaction = crash_handler;
    act.sa_flags = SA_SIGINFO;
    sigemptyset(&act.sa_mask);
    sigaction(sig, &act, old);
}

void raft_log_install_crash_handler(void) {
    if (g_crash_handler_installed) return;
    g_crash_handler_installed = 1;
    install_one(SIGSEGV, &g_old_segv);
    install_one(SIGABRT, &g_old_abrt);
    install_one(SIGBUS, &g_old_bus);
    install_one(SIGILL, &g_old_ill);
    install_one(SIGFPE, &g_old_fpe);
    raft_logf("CRASH_HANDLER_INSTALLED");
}
