#!/usr/bin/env python3
"""从 com.rlabrecque.steamworks.net.dll 的元数据字符串里提取 DllImport("steam_api64") 的入口名，
生成 C 桩源码并（可选）用 NDK clang 编成 arm64 的 libsteam_api64.so。
用途：Android 上没有 Steam；提供空实现让 Steamworks.NET 调用返回 0/false/null，而不是抛 DllNotFoundException。"""
import re, sys, subprocess, os, shutil
dll = 'Assets/Plugins/com.rlabrecque.steamworks.net.dll'
data = open(dll, 'rb').read()
names = set(m.decode() for m in re.findall(rb'Steam(?:API|Internal)_[A-Za-z0-9_]+', data))
names = sorted(n for n in names if not n.endswith('_t'))
out = sys.argv[1] if len(sys.argv) > 1 else '/tmp/steam_stub.c'
with open(out, 'w') as f:
    f.write('/* auto-generated Steamworks stub for Android (all calls return 0 / false / null) */\n')
    f.write('#include <stdint.h>\n')
    for n in names:
        f.write('uint64_t %s(void) { return 0; }\n' % n)
print('symbols', len(names), '->', out)
