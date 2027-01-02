#include <jni.h>
#include <android/log.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

#define LOG_TAG "RaftMono64Host"

typedef struct _MonoDomain MonoDomain;
typedef struct _MonoAssembly MonoAssembly;
typedef struct _MonoImage MonoImage;
typedef struct _MonoClass MonoClass;
typedef struct _MonoMethod MonoMethod;
typedef struct _MonoObject MonoObject;
typedef struct _MonoString MonoString;

extern void mono_config_parse(const char *filename);
extern void mono_jit_parse_options(int argc, char **argv);
extern MonoDomain *mono_jit_init_version(const char *domain_name, const char *runtime_version);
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

static char g_log[65536];
static size_t g_log_len = 0;

static void append_log(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int avail = (int)(sizeof(g_log) - g_log_len - 1);
    if (avail > 0) {
        int n = vsnprintf(g_log + g_log_len, (size_t)avail, fmt, ap);
        if (n > 0) {
            if (n > avail) n = avail;
            g_log_len += (size_t)n;
        }
    }
    va_end(ap);
    g_log[g_log_len < sizeof(g_log) ? g_log_len : sizeof(g_log) - 1] = 0;
}

static void log_line(const char *fmt, ...) {
    char line[1024];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(line, sizeof(line), fmt, ap);
    va_end(ap);
    append_log("%s\n", line);
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "%s", line);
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

JNIEXPORT jstring JNICALL
Java_com_raftport_monohost_MainActivity_runSelfTest(JNIEnv *env, jobject thiz, jstring files_dir_j) {
    (void)thiz;
    g_log_len = 0;
    g_log[0] = 0;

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
    setenv("MONO_PATH", managed_dir, 1);
    setenv("RAFT_MANAGED_DIR", managed_dir, 1);
    setenv("RAFT_MONO_USE_INTERPRETER", "1", 1);
    setenv("TMPDIR", tmp_dir, 1);
    setenv("HOME", files_dir, 1);

    mono_config_parse(NULL);
    log_line("mono_config_parse done");

    if (getenv("RAFT_MONO_USE_INTERPRETER") != NULL) {
        char *jit_options[] = { (char *)"--interpreter" };
        mono_jit_parse_options(1, jit_options);
        log_line("mono_jit_parse_options --interpreter done");
    }

    MonoDomain *domain = mono_jit_init_version("RaftMono64", "v4.0.30319");
    log_line("mono_jit_init_version -> %p", (void *)domain);
    if (!domain) {
        log_line("MONO_INIT_FAILED");
        (*env)->ReleaseStringUTFChars(env, files_dir_j, files_dir);
        return (*env)->NewStringUTF(env, g_log);
    }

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
            MonoObject *res = mono_runtime_invoke(run, NULL, NULL, &exc);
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
    return (*env)->NewStringUTF(env, g_log);
}
