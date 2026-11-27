// RenderAudit 采集端：在真机/编辑器里按固定参数把每个用例渲染一次，落 PNG + 参数快照。
// 只依赖 UnityEngine（不依赖 UnityEditor），因此能被 AndroidPort/tools/compile_check.sh 的 Roslyn 门禁真编译验证。
//
// 判据在 PC 侧由 tools/render_audit.py 执行；本类只负责"把输入固定住"，不参与判定。
// 关键约束：同一次审计里，相机、灯光、时间、材质参数必须来自同一个 manifest，不允许各用例各自默认。

using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;

namespace RaftPort.Audit
{
    [Serializable]
    public class AuditCase
    {
        public string name;             // 输出文件名（不含扩展名）
        public string shader;           // Shader.Find 用的名字
        public string mesh;             // "Quad" / "Sphere" / "Capsule"
        public string[] texPaths;       // 依次绑定到 t0..t3 的贴图（相对 manifest 目录，可为空）
        public string[] texProps;       // 对应的材质属性名（_MainTex / _Texture0 ...）
        public float[] cb0;             // $Globals 平铺：每 4 个 float 一行
        public float[] cb1;             // UnityPerCamera（只用于校验，运行时由引擎写）
        public float[] cb2;             // UnityLighting（只用于校验）
        public float[] cb3;             // 未定名缓冲，靠 SetGlobalVectorArray / 材质属性注入
        public float[] cb4;
        public float[] cameraPos;       // 3
        public float[] cameraEuler;     // 3
        public float[] lightDir;        // 3
        public float[] lightColor;      // 4
        public float lightIntensity;
        public int size;                // 正方形边长，默认 256
        public bool complete = true;    // 由 manifest 生成器判定；false 直接跳过，不拿默认值顶上
        public string blocker;          // 被什么卡住（缺哪个参数 / 哪个缓冲）
    }

    [Serializable]
    public class AuditManifest
    {
        public string version;
        public List<AuditCase> cases = new List<AuditCase>();
    }

    public class RenderAuditCapture : MonoBehaviour
    {
        public string manifestFile = "render_audit_manifest.json";
        public string outDir = "RenderAudit";

        void Start()
        {
            string manifestPath = Path.Combine(Application.persistentDataPath, manifestFile);
            if (!File.Exists(manifestPath))
            {
                Debug.LogError("[RenderAudit] manifest 不存在: " + manifestPath);
                return;
            }

            var manifest = JsonUtility.FromJson<AuditManifest>(File.ReadAllText(manifestPath));
            if (manifest == null || manifest.cases == null || manifest.cases.Count == 0)
            {
                Debug.LogError("[RenderAudit] manifest 为空");
                return;
            }

            string root = Path.Combine(Application.persistentDataPath, outDir);
            Directory.CreateDirectory(root);
            string baseDir = Path.GetDirectoryName(manifestPath);

            foreach (var c in manifest.cases)
            {
                if (!c.complete)
                {
                    Debug.LogWarning("[RenderAudit] skip " + c.name + " -> " + c.blocker);
                    continue;
                }
                try
                {
                    CaptureOne(c, root, baseDir);
                    Debug.Log("[RenderAudit] ok: " + c.name);
                }
                catch (Exception e)
                {
                    Debug.LogError("[RenderAudit] fail: " + c.name + " -> " + e.Message);
                }
            }
            Debug.Log("[RenderAudit] done -> " + root);
        }

        void CaptureOne(AuditCase c, string root, string baseDir)
        {
            int size = c.size > 0 ? c.size : 256;

            // 1) 相机：位置/朝向固定，透视参数固定，避免"看起来差不多"
            var camGo = new GameObject("AuditCam");
            var cam = camGo.AddComponent<Camera>();
            cam.transform.position = V3(c.cameraPos);
            cam.transform.eulerAngles = V3(c.cameraEuler);
            cam.fieldOfView = 35f;
            cam.nearClipPlane = 0.1f;
            cam.farClipPlane = 100f;
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0f, 0f, 0f, 1f);
            cam.allowHDR = false;
            cam.allowMSAA = false;

            // 2) 平行光：方向与颜色写死，shader 侧从 cb2 读到的就是这一份
            var lightGo = new GameObject("AuditLight");
            var light = lightGo.AddComponent<Light>();
            light.type = LightType.Directional;
            light.transform.rotation = Quaternion.LookRotation(-V3(c.lightDir));
            var lc = c.lightColor != null && c.lightColor.Length >= 3
                ? new Color(c.lightColor[0], c.lightColor[1], c.lightColor[2])
                : Color.white;
            light.color = lc;
            light.intensity = c.lightIntensity > 0 ? c.lightIntensity : 1f;

            // 3) 材质：只认重建后的 shader，名字对不上就直接失败，不做回退
            Shader sh = Shader.Find(c.shader);
            if (sh == null) throw new Exception("Shader.Find 失败: " + c.shader);
            var mat = new Material(sh);
            mat.hideFlags = HideFlags.DontSave;

            if (c.texProps != null && c.texPaths != null)
            {
                for (int i = 0; i < c.texProps.Length && i < c.texPaths.Length; i++)
                {
                    string p = Path.Combine(baseDir, c.texPaths[i]);
                    var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false);
                    if (!tex.LoadImage(File.ReadAllBytes(p)))
                        throw new Exception("贴图解码失败: " + p);
                    tex.wrapMode = TextureWrapMode.Clamp;
                    tex.filterMode = FilterMode.Bilinear;
                    mat.SetTexture(c.texProps[i], tex);
                }
            }

            // 4) 常量注入：cb3/cb4 没有语义名，只有行号；用 SetGlobalVectorArray 按行灌进去
            if (c.cb3 != null) mat.SetVectorArray("_cb3", Rows(c.cb3));
            if (c.cb4 != null) mat.SetVectorArray("_cb4", Rows(c.cb4));

            // 5) 几何：固定网格 + 固定变换
            var go = GameObject.CreatePrimitive(MeshOf(c.mesh));
            go.transform.position = Vector3.zero;
            go.transform.rotation = Quaternion.Euler(0f, 0f, 0f);
            go.transform.localScale = Vector3.one;
            var mr = go.GetComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;

            // 6) 渲染到 RT 并读回
            var rt = new RenderTexture(size, size, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear);
            rt.antiAliasing = 1;
            rt.Create();
            cam.targetTexture = rt;
            cam.Render();

            var readback = new Texture2D(size, size, TextureFormat.RGBA32, false, true);
            RenderTexture.active = rt;
            readback.ReadPixels(new Rect(0, 0, size, size), 0, 0, false);
            readback.Apply(false, false);
            RenderTexture.active = null;

            File.WriteAllBytes(Path.Combine(root, c.name + ".png"), readback.EncodeToPNG());

            // 7) 参数快照：审计器先比这个，参数不一致就不看像素
            var snap = new MaterialSnapshot
            {
                name = c.name,
                shader = c.shader,
                cb0 = c.cb0, cb1 = c.cb1, cb2 = c.cb2, cb3 = c.cb3, cb4 = c.cb4,
                cameraPos = c.cameraPos, cameraEuler = c.cameraEuler,
                lightDir = c.lightDir, lightColor = c.lightColor,
                lightIntensity = c.lightIntensity,
                size = size
            };
            File.WriteAllText(Path.Combine(root, c.name + ".params.json"), JsonUtility.ToJson(snap, true));

            cam.targetTexture = null;
            Destroy(rt); Destroy(readback); Destroy(mat); Destroy(go); Destroy(camGo); Destroy(lightGo);
        }

        [Serializable]
        public class MaterialSnapshot
        {
            public string name, shader;
            public float[] cb0, cb1, cb2, cb3, cb4;
            public float[] cameraPos, cameraEuler, lightDir, lightColor;
            public float lightIntensity;
            public int size;
        }

        static Vector3 V3(float[] a)
        {
            if (a == null || a.Length < 3) return Vector3.zero;
            return new Vector3(a[0], a[1], a[2]);
        }

        static Vector4[] Rows(float[] flat)
        {
            int n = flat.Length / 4;
            var rows = new Vector4[n];
            for (int i = 0; i < n; i++)
                rows[i] = new Vector4(flat[i * 4], flat[i * 4 + 1], flat[i * 4 + 2], flat[i * 4 + 3]);
            return rows;
        }

        static PrimitiveType MeshOf(string name)
        {
            switch ((name ?? "Quad").ToLowerInvariant())
            {
                case "sphere": return PrimitiveType.Sphere;
                case "capsule": return PrimitiveType.Capsule;
                case "cylinder": return PrimitiveType.Cylinder;
                default: return PrimitiveType.Quad;
            }
        }
    }
}
