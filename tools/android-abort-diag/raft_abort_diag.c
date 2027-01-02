#include <dlfcn.h>
#include <fcntl.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <unwind.h>

#define RAFT_BT_MAX_FRAMES 128

struct raft_bt_state {
    int fd;
    int count;
};

static void raft_write_str(int fd, const char *s) {
    if (fd >= 0 && s != 0) {
        size_t n = strlen(s);
        if (n > 0) write(fd, s, n);
    }
}

static void raft_write_hex(int fd, uintptr_t value) {
    static const char digits[] = "0123456789abcdef";
    char buf[2 + sizeof(value) * 2];
    int pos = (int)sizeof(buf);
    buf[--pos] = '\0';
    for (int i = 0; i < (int)sizeof(value) * 2; ++i) {
        buf[--pos] = digits[(value >> (i * 4)) & 0xf];
    }
    buf[--pos] = 'x';
    buf[--pos] = '0';
    raft_write_str(fd, buf);
}

static _Unwind_Reason_Code raft_unwind_cb(struct _Unwind_Context *ctx, void *arg) {
    struct raft_bt_state *st = (struct raft_bt_state *)arg;
    uintptr_t pc = (uintptr_t)_Unwind_GetIP(ctx);

    if (pc != 0 && st->fd >= 0) {
        Dl_info info;
        const char *name = "?";
        uintptr_t base = 0;
        uintptr_t offset = pc;

        memset(&info, 0, sizeof(info));
        if (dladdr((void *)pc, &info) != 0) {
            if (info.dli_fname != 0) name = info.dli_fname;
            if (info.dli_fbase != 0) {
                base = (uintptr_t)info.dli_fbase;
                if (pc >= base) offset = pc - base;
            }
        }

        char line[1024];
        int n = 0;
        const char *p = name;
        const char *base_name = p;
        while (*p) {
            if (*p == '/') base_name = p + 1;
            ++p;
        }

        /* Avoid snprintf/allocation while the process is inside an ART fatal abort. */
        raft_write_str(st->fd, "#");
        raft_write_hex(st->fd, (uintptr_t)st->count);
        raft_write_str(st->fd, " pc ");
        raft_write_hex(st->fd, offset);
        raft_write_str(st->fd, " ");
        raft_write_str(st->fd, base_name);
        if (info.dli_sname != 0) {
            raft_write_str(st->fd, " (");
            raft_write_str(st->fd, info.dli_sname);
            raft_write_str(st->fd, ")");
        }
        raft_write_str(st->fd, "\n");
        (void)line;
        (void)n;
    }

    ++st->count;
    return st->count < RAFT_BT_MAX_FRAMES ? _URC_NO_REASON : _URC_END_OF_STACK;
}

__attribute__((visibility("default")))
void raft_abort_capture_backtrace(const char *path) {
    if (path == 0) return;

    int fd = open(path, O_WRONLY | O_CREAT | O_APPEND | O_CLOEXEC, 0644);
    if (fd < 0) return;

    raft_write_str(fd, "=== NATIVE_ABORT_BACKTRACE_BEGIN ===\n");
    struct raft_bt_state st;
    st.fd = fd;
    st.count = 0;
    _Unwind_Backtrace(raft_unwind_cb, &st);
    raft_write_str(fd, "=== NATIVE_ABORT_BACKTRACE_END ===\n");
    close(fd);
}
