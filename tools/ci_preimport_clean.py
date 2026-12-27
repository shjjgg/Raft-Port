#!/usr/bin/env python3
"""Prevent NativeFormatImporter 'Do not use ReadObjectThreaded on scene objects' import livelock.

AssetRipper exported 126 LocalizeTarget_UnityUI_Text wrapper ScriptableObjects as
Assets/MonoBehaviour/MonoBehaviour_*.asset whose mTarget PPtr ({fileID:..., guid:<scene guid>, type:2})
points to a Text component INSIDE a .unity scene. Loading such an SO via NativeFormatImporter causes
PersistentManager::LoadRemainingPreallocatedObjects to loop forever emitting 25-line stack traces
(observed 915MB log / 80+ min infinite loop in CI Run 1).

LocalizeTarget.IsTargetReady() in game code re-binds mTarget at runtime via cmp.GetComponent<T>()
when mTarget == null, so nulling cross-scene PPtrs in standalone .asset files is behavior-preserving.
"""
import os
import re
import sys

root = sys.argv[1] if len(sys.argv) > 1 else 'Assets'
scene_guids = set()
for dp, _, fns in os.walk(root):
    for fn in fns:
        if fn.endswith('.unity.meta'):
            m = re.search(r'guid:\s*([0-9a-f]{32})', open(os.path.join(dp, fn)).read())
            if m:
                scene_guids.add(m.group(1))
print(f'[preimport] scene guids: {len(scene_guids)}')
if not scene_guids:
    sys.exit(0)

pat = re.compile(rb'\{fileID:\s*-?\d+,\s*guid:\s*([0-9a-f]{32}),\s*type:\s*2\}')
files_fixed = 0
refs_nulled = 0
for dp, _, fns in os.walk(root):
    for fn in fns:
        if not fn.endswith('.asset'):
            continue
        p = os.path.join(dp, fn)
        if os.path.getsize(p) > 50 * 1024 * 1024:
            continue
        data = open(p, 'rb').read()
        if b'type: 2}' not in data:
            continue
        cnt = [0]
        def repl(m):
            if m.group(1).decode() in scene_guids:
                cnt[0] += 1
                return b'{fileID: 0}'
            return m.group(0)
        new = pat.sub(repl, data)
        if cnt[0]:
            open(p, 'wb').write(new)
            files_fixed += 1
            refs_nulled += cnt[0]
print(f'[preimport] nulled {refs_nulled} scene-object PPtrs across {files_fixed} .asset files')
