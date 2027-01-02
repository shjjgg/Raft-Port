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
#include <signal.h>
#include <ucontext.h>
#include <sys/stat.h>
#include <sys/types.h>

#define RAFT_LOG_TAG "RaftMono64Host"
#define RAFT_LOG_RING_SIZE (256u * 1024u)
#define RAFT_LOG_LINE_SIZE 4096u

static char g_ring[RAFT_LOG_RING_SIZE];
static size_t g_ring_len = 0;
static int g_internal_fd = -1;
static int g_external_fd = -1;
static char g_stdio_path[1024];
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

void raft_log_set_stdio_path(const char *stdio_path) {
    g_stdio_path[0] = 0;
    if (stdio_path != NULL) {
        strncpy(g_stdio_path, stdio_path, sizeof(g_stdio_path) - 1);
        g_stdio_path[sizeof(g_stdio_path) - 1] = 0;
    }
}

void raft_log_redirect_stdio(const char *stdio_path) {
    if (stdio_path == NULL) return;
    raft_log_set_stdio_path(stdio_path);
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

static void crash_dump_stdio(int out_fd) {
    if (out_fd < 0 || g_stdio_path[0] == 0) return;

    int in_fd = open(g_stdio_path, O_RDONLY | O_CLOEXEC);
    if (in_fd < 0) {
        crash_write(out_fd, "CRASH_STDIO_OPEN_FAIL\n");
        return;
    }

    struct stat st;
    off_t start = 0;
    if (fstat(in_fd, &st) == 0 && S_ISREG(st.st_mode) && st.st_size > 65536) {
        start = st.st_size - 65536;
        if (lseek(in_fd, start, SEEK_SET) < 0) start = 0;
    }

    crash_write(out_fd, "===== CRASH_STDIO_TAIL_BEGIN =====\n");
    char buf[4096];
    for (;;) {
        ssize_t n = read(in_fd, buf, sizeof(buf));
        if (n > 0) {
            write_all_fd(out_fd, buf, (size_t)n);
        } else if (n < 0 && errno == EINTR) {
            continue;
        } else {
            break;
        }
    }
    crash_write(out_fd, "\n===== CRASH_STDIO_TAIL_END =====\n");
    close(in_fd);
}

void raft_log_dump_stdio_tail(void) {
    crash_dump_stdio(g_internal_fd);
    crash_dump_stdio(g_external_fd);
    fsync_best_effort(g_internal_fd);
    fsync_best_effort(g_external_fd);
}

static int valid_frame_ptr(uintptr_t fp) {
    return fp >= 0x10000 && (fp & 0xfu) == 0;
}

static void crash_dump_context(int out_fd, int sig, void *context) {
    uintptr_t pc = 0;
    uintptr_t lr = 0;
    uintptr_t fp = 0;

#if defined(__aarch64__)
    if (context != NULL) {
        const ucontext_t *uc = (const ucontext_t *)context;
        pc = (uintptr_t)uc->uc_mcontext.pc;
        lr = (uintptr_t)uc->uc_mcontext.regs[30];
        fp = (uintptr_t)uc->uc_mcontext.regs[29];
    }
#else
    (void)context;
#endif

    crash_write(out_fd, "CRASH_REG pc=");
    crash_write_hex(out_fd, pc);
    crash_write(out_fd, "CRASH_REG lr=");
    crash_write_hex(out_fd, lr);
    crash_write(out_fd, "CRASH_REG fp=");
    crash_write_hex(out_fd, fp);

    /*
     * _Unwind_Backtrace() can allocate or take runtime locks after a crash
     * inside Mono. For SIGABRT the AArch64 frame chain is normally intact and
     * direct frame records are enough to symbolize with the unstripped .so.
     */
    if (sig != SIGABRT || !valid_frame_ptr(fp)) return;

    crash_write(out_fd, "CRASH_FRAME_CHAIN_BEGIN\n");
    uintptr_t prev = 0;
    for (int i = 0; i < 48 && valid_frame_ptr(fp) && fp != prev; ++i) {
        uintptr_t next_fp = 0;
        uintptr_t ret_addr = 0;
        memcpy(&next_fp, (const void *)fp, sizeof(next_fp));
        memcpy(&ret_addr, (const void *)(fp + sizeof(uintptr_t)), sizeof(ret_addr));

        char label[40];
        int n = snprintf(label, sizeof(label), "FRAME[%d] fp=", i);
        if (n > 0) write_all_fd(out_fd, label, (size_t)n);
        crash_write_hex(out_fd, fp);
        crash_write(out_fd, " ret=");
        crash_write_hex(out_fd, ret_addr);

        if (!valid_frame_ptr(next_fp) || next_fp <= fp) break;
        prev = fp;
        fp = next_fp;
    }
    crash_write(out_fd, "CRASH_FRAME_CHAIN_END\n");
}

static struct sigaction g_old_segv;
static struct sigaction g_old_abrt;
static struct sigaction g_old_bus;
static struct sigaction g_old_ill;
static struct sigaction g_old_fpe;

static void crash_handler(int sig, siginfo_t *info, void *context) {
    static const char banner[] = "\n=== NATIVE_CRASH_BEGIN ===\n";
    write_all_fd(g_internal_fd, banner, sizeof(banner) - 1);
    write_all_fd(g_external_fd, banner, sizeof(banner) - 1);

    char msg[192];
    int n = snprintf(msg, sizeof(msg),
                     "NATIVE_CRASH signal=%d code=%d fault_addr=%p\n",
                     sig, info ? info->si_code : 0,
                     info ? info->si_addr : NULL);
    if (n > 0) {
        write_all_fd(g_internal_fd, msg, (size_t)n);
        write_all_fd(g_external_fd, msg, (size_t)n);
    }

    crash_dump_context(g_internal_fd, sig, context);
    crash_dump_context(g_external_fd, sig, context);
    crash_dump_stdio(g_internal_fd);
    crash_dump_stdio(g_external_fd);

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
