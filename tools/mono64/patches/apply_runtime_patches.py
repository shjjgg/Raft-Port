#!/usr/bin/env python3
"""Apply minimal Android runtime compatibility patches to Unity Mono.

The patches here are platform bring-up fixes only. They do not modify Raft
game code, game assets, or Unity player behavior beyond making the cross-built
Android BCL icalls functional.
"""

from pathlib import Path
import sys


MARKER = "RAFT_NON_WINDOWS_ECVT_S"

OLD_ECVT = '''void
ves_icall_System_Runtime_RuntimeImports_ecvt_s(char *buffer, size_t sizeInBytes, double value, int count, int* dec, int* sign)
{
#if defined(TARGET_WIN32) || defined(HOST_WIN32)
\t_ecvt_s(buffer, sizeInBytes, value, count, dec, sign);
#endif
}
'''

NEW_ECVT = '''#if !defined(TARGET_WIN32) && !defined(HOST_WIN32)
/*
 * RAFT_NON_WINDOWS_ECVT_S
 * Unity Mono leaves this CoreRT NumberFormatter icall empty on non-Windows.
 * Android therefore formats Single/Double values as zero. Implement the same
 * decimal-digit contract as Win32 _ecvt_s using snprintf scientific notation.
 */
static void
raft_ecvt_s_android(char *buffer, size_t sizeInBytes, double value, int count, int *dec, int *sign)
{
\tif (dec != NULL)
\t\t*dec = 0;
\tif (sign != NULL)
\t\t*sign = 0;
\tif (buffer == NULL || sizeInBytes == 0)
\t\treturn;

\tbuffer[0] = '\\0';
\tif (!isfinite(value))
\t\treturn;

\tif (sign != NULL)
\t\t*sign = signbit(value) ? 1 : 0;

\tif (count < 1)
\t\tcount = 1;
\tif (count > 32)
\t\tcount = 32;
\tif (sizeInBytes < (size_t)(count + 1))
\t\tcount = (int)sizeInBytes - 1;
\tif (count < 1)
\t\treturn;

\tchar temp[128];
\tint printed = snprintf(temp, sizeof(temp), "%.*e", count - 1, value);
\tif (printed <= 0 || (size_t)printed >= sizeof(temp))
\t\treturn;

\tint exponent = 0;
\tchar *exponent_pos = strpbrk(temp, "eE");
\tif (exponent_pos != NULL) {
\t\t*exponent_pos = '\\0';
\t\tchar *p = exponent_pos + 1;
\t\tint exponent_sign = 1;

\t\tif (*p == '-') {
\t\t\texponent_sign = -1;
\t\t\t++p;
\t\t} else if (*p == '+') {
\t\t\t++p;
\t\t}

\t\twhile (*p >= '0' && *p <= '9') {
\t\t\texponent = exponent * 10 + (*p - '0');
\t\t\t++p;
\t\t}
\t\texponent *= exponent_sign;
\t}

\tint digits = 0;
\tfor (const char *p = temp; *p != '\\0' && digits < count; ++p) {
\t\tif (*p >= '0' && *p <= '9')
\t\t\tbuffer[digits++] = *p;
\t}
\twhile (digits < count)
\t\tbuffer[digits++] = '0';
\tbuffer[digits] = '\\0';

\tif (dec != NULL)
\t\t*dec = exponent + 1;
}
#endif

void
ves_icall_System_Runtime_RuntimeImports_ecvt_s(char *buffer, size_t sizeInBytes, double value, int count, int* dec, int* sign)
{
#if defined(TARGET_WIN32) || defined(HOST_WIN32)
\t_ecvt_s(buffer, sizeInBytes, value, count, dec, sign);
#else
\traft_ecvt_s_android(buffer, sizeInBytes, value, count, dec, sign);
#endif
}
'''


def patch_ecvt(icall_c: Path) -> None:
    text = icall_c.read_text(encoding="utf-8", errors="replace")

    if MARKER in text:
        print("ecvt_s patch already applied")
        return

    if OLD_ECVT not in text:
        raise SystemExit("Could not find expected empty ecvt_s icall body")

    if "#include <math.h>" not in text:
        old_include = '#include <string.h>\n'
        if old_include not in text:
            raise SystemExit("Could not find string.h include anchor")
        text = text.replace(old_include, old_include + '#include <math.h>\n', 1)

    text = text.replace(OLD_ECVT, NEW_ECVT, 1)
    icall_c.write_text(text, encoding="utf-8")
    print("Applied Android ecvt_s patch")


def main() -> int:
    mono_root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("unity-mono")
    icall_c = mono_root / "mono" / "metadata" / "icall.c"
    if not icall_c.is_file():
        raise SystemExit(f"Missing {icall_c}")

    patch_ecvt(icall_c)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
