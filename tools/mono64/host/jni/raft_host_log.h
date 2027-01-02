#ifndef RAFT_HOST_LOG_H
#define RAFT_HOST_LOG_H

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Native logger used before and during Mono startup.
 *
 * It intentionally has no dependency on Mono, JNI object lifetime, or the
 * Java UI. Every record is written immediately and fsync()'d so a native
 * abort/SIGSEGV does not lose the last startup probes.
 */
void raft_log_init(const char *internal_path, const char *external_path);
void raft_log_redirect_stdio(const char *stdio_path);
void raft_log_set_stdio_path(const char *stdio_path);
void raft_log_dump_stdio_tail(void);
void raft_log_install_crash_handler(void);
void raft_logf(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void raft_log_write(const char *data, size_t length);
const char *raft_log_buffer(void);

#ifdef __cplusplus
}
#endif

#endif
