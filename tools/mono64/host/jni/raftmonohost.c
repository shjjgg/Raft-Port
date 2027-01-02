#include <jni.h>
#include <dlfcn.h>
#include <signal.h>
#include <ctype.h>
#include <math.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

#include "raft_host_log.h"

typedef struct _MonoDomain MonoDomain;
typedef struct _MonoAssembly MonoAssembly;
typedef struct _MonoImage MonoImage;
typedef struct _MonoClass MonoClass;
typedef struct _MonoMethod MonoMethod;
typedef struct _MonoObject MonoObject;
typedef struct _MonoString MonoString;

extern void mono_config_parse(const char *filename);
extern MonoDomain *mono_jit_init_version(const char *domain_name, const char *runtime_version);
extern void mono_add_internal_call(const char *name, const void *method);

/*
 * Defined by Mono mini-runtime. The normal --interpreter option reaches
 * mono_check_interp_supported(), which aborts for this cross-built target.
 * Set the same runtime state directly before mini_init().
 */
extern int mono_use_interpreter;
struct raft_mono_ee_features {
    int use_aot_trampolines;
    int force_use_interpreter;
};
extern struct raft_mono_ee_features mono_ee_features;

typedef int raft_mono_bool;
typedef void (*raft_mono_print_func)(const char *string, raft_mono_bool is_stdout);
typedef void (*raft_mono_log_func)(const char *log_domain, const char *log_level,
                                   const char *message, raft_mono_bool fatal, void *user_data);
extern void mono_trace_set_log_handler(raft_mono_log_func callback, void *user_data);
extern void mono_trace_set_print_handler(raft_mono_print_func callback);
extern void mono_trace_set_printerr_handler(raft_mono_print_func callback);
extern MonoAssembly *mono_domain_assembly_open(MonoDomain *domain, const char *name);
extern MonoImage *mono_assembly_get_image(MonoAssembly *assembly);
extern const char *mono_image_get_name(MonoImage *image);
extern MonoClass *mono_class_from_name(MonoImage *image, const char *name_space, const char *name);
extern MonoMethod *mono_class_get_method_from_name(MonoClass *klass, const char *name, int param_count);
extern MonoObject *mono_runtime_invoke(MonoMethod *method, void *obj, void **params, MonoObject **exc);
extern MonoString *mono_string_to_utf8_checked(MonoString *string, MonoObject **exc);
extern char *mono_string_to_utf8(MonoString *string);
extern MonoString *mono_object_to_string(MonoObject *obj, MonoObject **exc);
extern void mono_free(void *ptr);

static void log_line(const char *fmt, ...) {
    char line[4096];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(line, sizeof(line), fmt, ap);
    va_end(ap);
    raft_logf("%s", line);
}

static volatile sig_atomic_t g_mono_fatal_aborting = 0;

static void raft_mono_print_handler(const char *message, raft_mono_bool is_stdout) {
    raft_logf("MONO_PRINT_%s %s", is_stdout ? "OUT" : "ERR",
              message ? message : "(null)");
}

static void raft_mono_log_handler(const char *log_domain, const char *log_level,
                                  const char *message, raft_mono_bool fatal,
                                  void *user_data) {
    (void)user_data;
    raft_logf("MONO_LOG domain=%s level=%s fatal=%d message=%s",
              log_domain ? log_domain : "(null)",
              log_level ? log_level : "(null)",
              fatal ? 1 : 0,
              message ? message : "(null)");

    /* The Mono log-handler contract requires fatal callbacks to terminate. */
    if (fatal && !g_mono_fatal_aborting) {
        g_mono_fatal_aborting = 1;
        raft_log_dump_stdio_tail();
        fsync(STDOUT_FILENO);
        fsync(STDERR_FILENO);
        signal(SIGABRT, SIG_DFL);
        abort();
    }
}

static void install_mono_diagnostic_handlers(const char *where) {
    mono_trace_set_log_handler(raft_mono_log_handler, NULL);
    mono_trace_set_print_handler(raft_mono_print_handler);
    mono_trace_set_printerr_handler(raft_mono_print_handler);

    Dl_info info;
    memset(&info, 0, sizeof(info));
    if (dladdr((const void *)mono_jit_init_version, &info) != 0) {
        raft_logf("MONO_MODULE at=%s base=%p path=%s", where,
                  info.dli_fbase, info.dli_fname ? info.dli_fname : "(unknown)");
    } else {
        raft_logf("MONO_MODULE dladdr failed at=%s", where);
    }
    raft_logf("MONO_TRACE_HANDLERS_INSTALLED at=%s", where);
}

static void describe_exception(const char *where, MonoObject *exc) {
    if (!exc) return;
    MonoObject *conv_exc = NULL;
    MonoString *s = mono_object_to_string(exc, &conv_exc);
    if (s) {
        char *utf8 = mono_string_to_utf8(s);
        if (utf8) {
            log_line("%s: EXCEPTION: %s", where, utf8);
            mono_free(utf8);
            return;
        }
    }
    log_line("%s: EXCEPTION object=%p (ToString failed)", where, (void *)exc);
}

/*
 * Unity Mono's non-Windows build leaves
 * ves_icall_System_Runtime_RuntimeImports_ecvt_s() empty. The Raft BCL uses
 * the CoreRT Number formatter, so Single/Double formatting sees an empty
 * digit buffer and prints zero. Provide the same ecvt contract locally and
 * override the icall after runtime initialization.
 */
static int g_raft_ecvt_call_count;

static void raft_ecvt_s(unsigned char *buffer, int size_in_bytes,
                        double value, int count, int *decimal_point, int *sign) {
    if (decimal_point != NULL) *decimal_point = 0;
    if (sign != NULL) *sign = 0;
    if (buffer == NULL || size_in_bytes <= 0) return;
    buffer[0] = 0;

    if (!isfinite(value)) return;
    if (sign != NULL) *sign = signbit(value) ? 1 : 0;

    if (count < 1) count = 1;
    if (count > 32) count = 32;
    if (size_in_bytes < count + 1) count = size_in_bytes - 1;
    if (count < 1) return;

    char temp[128];
    int printed = snprintf(temp, sizeof(temp), "%.*e", count - 1, value);
    if (printed <= 0 || (size_t)printed >= sizeof(temp)) return;

    int exponent = 0;
    char *exponent_pos = strpbrk(temp, "eE");
    if (exponent_pos != NULL) {
        *exponent_pos = 0;
        char *p = exponent_pos + 1;
        int exponent_sign = 1;
        if (*p == '-') {
            exponent_sign = -1;
            p++;
        } else if (*p == '+') {
            p++;
        }
        while (*p >= '0' && *p <= '9') {
            exponent = exponent * 10 + (*p - '0');
            p++;
        }
        exponent *= exponent_sign;
    }

    int digits = 0;
    for (const char *p = temp; *p != 0 && digits < count; ++p) {
        if (*p >= '0' && *p <= '9') {
            buffer[digits++] = (unsigned char)*p;
        }
    }
    while (digits < count) buffer[digits++] = '0';
    buffer[digits] = 0;

    if (decimal_point != NULL) *decimal_point = exponent + 1;

    int call_index = g_raft_ecvt_call_count++;
    if (call_index < 12) {
        raft_logf("ECVT_FIX call=%d value=%.17g count=%d dec=%d sign=%d digits=%s",
                  call_index, value, count, exponent + 1,
                  sign != NULL ? *sign : 0, buffer);
    }
}

JNIEXPORT void JNICALL
Java_com_raftport_monohost_MainActivity_nativeInitLog(
        JNIEnv *env, jobject thiz,
        jstring internal_path_j, jstring external_path_j, jstring stdio_path_j) {
    (void)thiz;
    const char *internal_path = internal_path_j ? (*env)->GetStringUTFChars(env, internal_path_j, NULL) : NULL;
    const char *external_path = external_path_j ? (*env)->GetStringUTFChars(env, external_path_j, NULL) : NULL;
    const char *stdio_path = stdio_path_j ? (*env)->GetStringUTFChars(env, stdio_path_j, NULL) : NULL;

    raft_log_init(internal_path, external_path);
    if (stdio_path) raft_log_redirect_stdio(stdio_path);
    raft_logf("NATIVE_LOG_INIT_FROM_JAVA");

    if (internal_path) (*env)->ReleaseStringUTFChars(env, internal_path_j, internal_path);
    if (external_path) (*env)->ReleaseStringUTFChars(env, external_path_j, external_path);
    if (stdio_path) (*env)->ReleaseStringUTFChars(env, stdio_path_j, stdio_path);
}

JNIEXPORT jstring JNICALL
Java_com_raftport_monohost_MainActivity_runSelfTest(JNIEnv *env, jobject thiz, jstring files_dir_j) {
    (void)thiz;

    const char *files_dir = (*env)->GetStringUTFChars(env, files_dir_j, NULL);
    if (!files_dir) return (*env)->NewStringUTF(env, "GetStringUTFChars failed");

    char managed_dir[1024];
    char tmp_dir[1024];
    char self_test[1024];
    char raft_asm[1024];
    snprintf(managed_dir, sizeof(managed_dir), "%s/managed", files_dir);
    snprintf(tmp_dir, sizeof(tmp_dir), "%s/tmp", files_dir);
    snprintf(self_test, sizeof(self_test), "%s/managed/SelfTest.dll", files_dir);
    snprintf(raft_asm, sizeof(raft_asm), "%s/managed/Assembly-CSharp.dll", files_dir);

    log_line("RaftMono64 host start, ptr_size=%u", (unsigned)sizeof(void *));
    raft_log_install_crash_handler();
    setenv("MONO_PATH", managed_dir, 1);
    setenv("RAFT_MANAGED_DIR", managed_dir, 1);
    setenv("TMPDIR", tmp_dir, 1);
    setenv("HOME", files_dir, 1);

    log_line("BEFORE mono_config_parse");
    mono_config_parse(NULL);
    log_line("mono_config_parse done");

    install_mono_diagnostic_handlers("after mono_config_parse");

    /*
     * The interpreter is an explicit experiment now. Forcing it before
     * mini_init() aborts on this cross-built runtime and is not required for
     * the JIT/reflection diagnostic path.
     */
    const char *enable_interp = getenv("RAFT_MONO_ENABLE_INTERP");
    if (enable_interp != NULL && enable_interp[0] == '1') {
        log_line("BEFORE direct interpreter state set");
        mono_use_interpreter = 1;
        mono_ee_features.use_aot_trampolines = 1;
        mono_ee_features.force_use_interpreter = 1;
        log_line("interpreter state set mono_use_interpreter=%d force=%d",
                 mono_use_interpreter, mono_ee_features.force_use_interpreter);
    } else {
        log_line("interpreter state untouched; using default JIT mode");
    }

    log_line("BEFORE mono_jit_init_version");
    MonoDomain *domain = mono_jit_init_version("RaftMono64", "v4.0.30319");
    log_line("mono_jit_init_version -> %p", (void *)domain);
    if (domain) {
        mono_add_internal_call("System.Runtime.RuntimeImports::_ecvt_s",
                               (const void *)raft_ecvt_s);
        log_line("ECVT_ICALL_OVERRIDE_REGISTERED");
    }
    if (!domain) {
        log_line("MONO_INIT_FAILED");
        (*env)->ReleaseStringUTFChars(env, files_dir_j, files_dir);
        return (*env)->NewStringUTF(env, raft_log_buffer());
    }

    log_line("BEFORE open SelfTest.dll");
    MonoAssembly *self_asm = mono_domain_assembly_open(domain, self_test);
    log_line("SelfTest assembly -> %p", (void *)self_asm);
    if (self_asm) {
        MonoImage *img = mono_assembly_get_image(self_asm);
        if (img) log_line("SelfTest image=%s", mono_image_get_name(img));

        MonoClass *cls = mono_class_from_name(img, "", "MonoHostSelfTest");
        log_line("SelfTest class -> %p", (void *)cls);
        MonoMethod *run = cls ? mono_class_get_method_from_name(cls, "Run", 0) : NULL;
        log_line("SelfTest Run method -> %p", (void *)run);
        if (run) {
            MonoObject *exc = NULL;
            log_line("BEFORE invoke SelfTest.Run");
            MonoObject *res = mono_runtime_invoke(run, NULL, NULL, &exc);
            log_line("AFTER invoke SelfTest.Run exc=%p", (void *)exc);
            if (exc) {
                describe_exception("SelfTest.Run", exc);
            } else if (res) {
                char *str = mono_string_to_utf8((MonoString *)res);
                log_line("SELFTEST_RESULT: %s", str ? str : "(null)");
                if (str) mono_free(str);
            } else {
                log_line("SELFTEST_RESULT: null");
            }
        }
    }

    log_line("--- loading original Raft Assembly-CSharp.dll ---");
    log_line("BEFORE open Assembly-CSharp.dll");
    MonoAssembly *raft = mono_domain_assembly_open(domain, raft_asm);
    log_line("Raft assembly -> %p", (void *)raft);
    if (raft) {
        MonoImage *rimg = mono_assembly_get_image(raft);
        if (rimg) {
            log_line("Raft image=%s", mono_image_get_name(rimg));
            MonoClass *ext = mono_class_from_name(rimg, "", "ExtensionMethods");
            log_line("Raft class ExtensionMethods -> %p", (void *)ext);
            MonoMethod *big = ext ? mono_class_get_method_from_name(ext, "BiggestOfValues", 1) : NULL;
            log_line("Raft method ExtensionMethods.BiggestOfValues(float[] args) -> %p", (void *)big);
            MonoClass *boid = mono_class_from_name(rimg, "", "BoidHelper");
            log_line("Raft class BoidHelper -> %p", (void *)boid);
            MonoClass *rgd = mono_class_from_name(rimg, "", "RGD_Block");
            log_line("Raft class RGD_Block -> %p", (void *)rgd);
        }
    }

    log_line("RAFT_MONO64_HOST_DONE");
    (*env)->ReleaseStringUTFChars(env, files_dir_j, files_dir);
    return (*env)->NewStringUTF(env, raft_log_buffer());
}
