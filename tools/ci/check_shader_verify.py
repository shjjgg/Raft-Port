#!/usr/bin/env python3
import json
import sys

try:
    with open("Evidence/shader_verify.json", "r", encoding="utf-8") as f:
        d = json.load(f)
except Exception as e:
    print("Missing or invalid Evidence/shader_verify.json:", e)
    sys.exit(5)

print("shader verify json:", d)
if d.get("badShaderUtilCount", 1) != 0:
    print("SHADER VERIFY FAILED")
    sys.exit(5)
print("SHADER VERIFY PASSED: ShaderHasError = 0 on all custom shaders")
