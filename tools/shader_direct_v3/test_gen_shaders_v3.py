#!/usr/bin/env python3
"""Unit tests for gen_shaders_v3 root-cause fixes (stdlib only, no Unity assets needed).

Run:
  python3 -m unittest discover -s tools/shader_direct_v3 -p 'test_*.py' -v
"""
import importlib.util
import json
import os
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
GEN_PATH = os.path.join(HERE, 'gen_shaders_v3.py')


class GenShaderV3RegressionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls._td = tempfile.TemporaryDirectory(prefix='gen_v3_test_')
        base = cls._td.name
        work = os.path.join(base, 'work')
        backup = os.path.join(base, 'backup')
        out = os.path.join(base, 'out')
        for d in (work, backup, out):
            os.makedirs(d)
        with open(os.path.join(work, 'meta.json'), 'w') as fh:
            json.dump({'shaders': []}, fh)
        os.environ['RAFT_SHADER_WORK'] = work
        os.environ['RAFT_SHADER_BACKUP_DIR'] = backup
        os.environ['RAFT_SHADER_OUT_DIR'] = out

        spec = importlib.util.spec_from_file_location('gen_shaders_v3_testmod', GEN_PATH)
        cls.G = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(cls.G)

    @classmethod
    def tearDownClass(cls):
        cls._td.cleanup()

    def test_ttypes_dimensions_win_over_tmap_2d_and_properties_2d(self):
        hlsl = (
            'Texture2D<unorm float4> t0;\n'
            'TextureCube<unorm float4> t2;\n'
            'Texture3D<unorm float4> t4;\n'
            'struct IN { float4 pos : SV_Position; float3 uv : TEXCOORD0; };\n'
            'float4 main(IN i) : SV_Target\n'
            '{\n'
            '    float4 a = t0.Sample(s0, i.uv.xy);\n'
            '    float4 b = t2.Sample(s2, i.uv.xyz);\n'
            '    float4 c = t4.Sample(s4, i.uv.xyz);\n'
            '    return a + b + c;\n'
            '}\n'
        )
        # tmap and Properties both report code 4 / Texture2D (the historical bug scenario)
        tmap = {0: ('_MainTex', 4), 2: ('_CubeTex', 4), 4: ('_VolTex', 4)}
        prop_dims = {'_CubeTex': 'Texture2D', '_VolTex': 'Texture2D'}
        info = self.G.stage_info(hlsl, tmap, {}, {}, prop_dims)
        self.assertEqual(info['tex_decl']['_MainTex'], 'Texture2D')
        self.assertEqual(info['tex_decl']['_CubeTex'], 'TextureCube')
        self.assertEqual(info['tex_decl']['_VolTex'], 'Texture3D')

    def test_assemble_omits_unity_builtins_and_guards_glstate(self):
        G = self.G
        orig_cpd = G.collect_param_decls

        def fake_cpd(infos):
            return [
                'float4x4 unity_ObjectToWorld;',
                'float4x4 unity_WorldToObject;',
                'float4 glstate_lightmodel_ambient;',
                'float4 unity_AmbientSky;',
                'float4 _MyCustomParam;',
            ]

        code = ''
        try:
            G.collect_param_decls = fake_cpd
            vs = 'float4 main(float4 v : POSITION) : SV_Position { return v; }'
            ps = 'float4 main(float4 v : SV_Position) : SV_Target { return v; }'
            code, _ = G.assemble_pair_clean(vs, ps, {}, {}, ({}, {}), ({}, {}), {})
        finally:
            G.collect_param_decls = orig_cpd

        self.assertNotIn('float4x4 unity_ObjectToWorld;', code)
        self.assertIn('#if !defined(SHADER_API_GLCORE)', code)
        self.assertIn('float4 glstate_lightmodel_ambient;', code)
        self.assertIn('float4 _MyCustomParam;', code)
        self.assertNotIn('float4x4 unity_WorldToObject;', code)
        self.assertIn('float4 unity_AmbientSky;', code)
        gl_idx = code.index('float4 glstate_lightmodel_ambient;')
        amb_idx = code.index('float4 unity_AmbientSky;')
        pre_gl = code[max(0, gl_idx - 200):gl_idx]
        pre_amb = code[max(0, amb_idx - 120):amb_idx]
        self.assertIn('!defined(SHADER_API_GLCORE)', pre_gl)
        self.assertIn('!defined(SHADER_API_GLCORE)', pre_amb)
        self.assertIn('NO_FULL_STANDARD_SHADER', pre_gl)



if __name__ == '__main__':
    unittest.main()
