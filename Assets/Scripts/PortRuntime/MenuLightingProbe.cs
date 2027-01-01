using System.Collections;
using System.Text;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace RaftPort
{
    // 采集主菜单光照/天空盒/水面渲染实况写入 raft.log（PortLog.Stage），用于精确定位“天空海面全黑”。
    public class MenuLightingProbe : MonoBehaviour
    {
        void OnEnable()
        {
            SceneManager.sceneLoaded += OnSceneLoaded;
            StartCoroutine(SnapshotRoutine("boot+5s", 5f));
        }

        void OnDisable()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
        }

        void OnSceneLoaded(Scene s, LoadSceneMode m)
        {
            StartCoroutine(SnapshotRoutine(s.name + "+6s", 6f));
            StartCoroutine(SnapshotRoutine(s.name + "+14s", 14f));
        }

        IEnumerator SnapshotRoutine(string tag, float delay)
        {
            yield return new WaitForSecondsRealtime(delay);
            Dump(tag);
            if (SceneManager.GetActiveScene().name == "MainMenuScene") ApplyMainMenuLightingGuard(tag);
        }

        static string Col(Color c)
        {
            return "(" + c.r.ToString("F2") + "," + c.g.ToString("F2") + "," + c.b.ToString("F2") + "," + c.a.ToString("F2") + ")";
        }

        static string Vec(Vector3 v)
        {
            return "(" + v.x.ToString("F1") + "," + v.y.ToString("F1") + "," + v.z.ToString("F1") + ")";
        }

        static void ApplyMainMenuLightingGuard(string tag)
        {
            try
            {
                bool anyActiveSun = false;
                Light firstDir = null;
                foreach (var l in Object.FindObjectsOfType<Light>(false))
                {
                    if (l == null || l.type != LightType.Directional) continue;
                    if (firstDir == null) firstDir = l;
                    if (l.isActiveAndEnabled && l.intensity > 0.05f) anyActiveSun = true;
                }
                if (!anyActiveSun)
                {
                    Light target = RenderSettings.sun != null ? RenderSettings.sun : firstDir;
                    if (target != null)
                    {
                        target.gameObject.SetActive(true);
                        target.enabled = true;
                        target.intensity = Mathf.Max(target.intensity, 1.25f);
                        if (target.color.r + target.color.g + target.color.b < 0.15f) target.color = new Color(1f, 0.97f, 0.9f);
                        PortLog.Stage("LIGHT_GUARD", tag + " re-enabled directional light " + target.name + " i=" + target.intensity.ToString("F2"));
                    }
                }
                // 不使用假天空盒替代，保留真实 Azure Sky 渲染结果以便验收 1:1 还原度
                var sky = RenderSettings.skybox;
                PortLog.Stage("SKY_NO_SUBST", tag + " skybox=" + (sky != null ? sky.name : "null"));
            }
            catch (System.Exception e) { PortLog.Warn("LIGHT_GUARD_FAIL " + e.Message); }
        }

        static void DumpAzureSkyController()
        {
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.NonPublic;
            foreach (var mb in Object.FindObjectsOfType<MonoBehaviour>(false))
            {
                if (mb == null || mb.GetType().Name != "AzureSkyController") continue;
                var t = mb.GetType();
                var sb = new StringBuilder("compActive=").Append(mb.isActiveAndEnabled);
                foreach (var f in t.GetFields(flags))
                {
                    string fn = f.Name.ToLowerInvariant();
                    if (fn.Contains("skymaterial") || fn.Contains("skydome") || fn == "sun" || fn.Contains("suntransform") || fn.Contains("moontransform") || fn.Contains("timetext"))
                    {
                        try
                        {
                            var v = f.GetValue(mb);
                            var uo = v as Object;
                            if (uo != null) sb.Append(' ').Append(f.Name).Append('=').Append(uo.name).Append("(act=").Append(uo is GameObject ? ((GameObject)uo).activeInHierarchy.ToString() : "?").Append(')');
                            else sb.Append(' ').Append(f.Name).Append('=').Append(v == null ? "null" : v.GetType().Name);
                        }
                        catch { }
                    }
                }
                try
                {
                    var of = t.GetField("options", flags);
                    if (of != null)
                    {
                        var ov = of.GetValue(mb);
                        if (ov != null)
                        {
                            var ot = ov.GetType();
                            foreach (string k in new[] { "shaderMode", "cloudMode", "lightSpeed", "sunSize", "exposure" })
                            {
                                var pf = ot.GetField(k, flags);
                                if (pf != null) sb.Append(" opt.").Append(k).Append('=').Append(pf.GetValue(ov));
                            }
                        }
                    }
                }
                catch { }
                PortLog.Stage("AZURE_CTRL", sb.ToString());
            }
        }

        void Dump(string tag)
        {
            try
            {
                var sb = new StringBuilder(2048);
                int ql = QualitySettings.GetQualityLevel();
                sb.Append("tag=").Append(tag)
                  .Append(" quality=").Append(ql).Append("/").Append(ql >= 0 && ql < QualitySettings.names.Length ? QualitySettings.names[ql] : "?")
                  .Append(" plCount=").Append(QualitySettings.pixelLightCount)
                  .Append(" shadows=").Append(QualitySettings.shadows)
                  .Append(" shDist=").Append(QualitySettings.shadowDistance)
                  .Append(" gpu=").Append(SystemInfo.graphicsDeviceName).Append("/").Append(SystemInfo.graphicsDeviceType);
                PortLog.Stage("LIGHT_QUALITY", sb.ToString());

                sb.Length = 0;
                var sky = RenderSettings.skybox;
                sb.Append("skybox=").Append(sky != null ? sky.name : "null")
                  .Append(" shader=").Append(sky != null && sky.shader != null ? sky.shader.name : "null")
                  .Append(" supported=").Append(sky != null && sky.shader != null && sky.shader.isSupported)
                  .Append(" ambMode=").Append(RenderSettings.ambientMode)
                  .Append(" ambInt=").Append(RenderSettings.ambientIntensity.ToString("F2"))
                  .Append(" ambSky=").Append(Col(RenderSettings.ambientSkyColor))
                  .Append(" ambEq=").Append(Col(RenderSettings.ambientEquatorColor))
                  .Append(" ambGround=").Append(Col(RenderSettings.ambientGroundColor))
                  .Append(" ambLight=").Append(Col(RenderSettings.ambientLight))
                  .Append(" fog=").Append(RenderSettings.fog).Append("/").Append(Col(RenderSettings.fogColor)).Append("/").Append(RenderSettings.fogMode);
                var sun = RenderSettings.sun;
                if (sun != null) sb.Append(" sun=").Append(sun.name).Append(":on=").Append(sun.isActiveAndEnabled).Append("/i=").Append(sun.intensity.ToString("F2")).Append("/col=").Append(Col(sun.color));
                PortLog.Stage("LIGHT_ENV", sb.ToString());

                try
                {
                    var lights = Object.FindObjectsOfType<Light>(false);
                    int dirCnt = 0;
                    var ds = new StringBuilder();
                    foreach (var l in lights)
                    {
                        if (l == null || l.type != LightType.Directional) continue;
                        dirCnt++;
                        if (ds.Length < 450)
                            ds.Append('[').Append(l.name).Append(" on=").Append(l.isActiveAndEnabled).Append(" i=").Append(l.intensity.ToString("F2"))
                              .Append(" col=").Append(Col(l.color)).Append(" mask=").Append(l.cullingMask).Append(" sh=").Append(l.shadows).Append(']');
                    }
                    PortLog.Stage("LIGHT_DIR", "totalLights=" + lights.Length + " dirCount=" + dirCnt + " dirs=" + ds);
                }
                catch (System.Exception e) { PortLog.Warn("LIGHT_DIR_ERR " + e.Message); }

                try
                {
                    var cams = Object.FindObjectsOfType<Camera>(false);
                    Camera best = null;
                    foreach (var c in cams) if (c != null && c.isActiveAndEnabled && (best == null || c.depth > best.depth)) best = c;
                    if (best != null)
                        PortLog.Stage("LIGHT_CAM", "activeCams=" + cams.Length + " main=" + best.name + " clear=" + best.clearFlags + " bg=" + Col(best.backgroundColor)
                            + " mask=" + best.cullingMask + " near=" + best.nearClipPlane + " far=" + best.farClipPlane + " fov=" + best.fieldOfView
                            + " ortho=" + best.orthographic + " rect=" + best.rect + " pos=" + Vec(best.transform.position) + " rot=" + Vec(best.transform.eulerAngles));
                    else PortLog.Stage("LIGHT_CAM", "no active camera");
                }
                catch (System.Exception e) { PortLog.Warn("LIGHT_CAM_ERR " + e.Message); }

                try
                {
                    var rends = Object.FindObjectsOfType<Renderer>(false);
                    var sbR = new StringBuilder(1024);
                    int found = 0;
                    foreach (var r in rends)
                    {
                        if (r == null || r.sharedMaterial == null || r.sharedMaterial.shader == null) continue;
                        string n = r.gameObject.name;
                        string sn = r.sharedMaterial.shader.name;
                        string low = (n + "|" + sn).ToLowerInvariant();
                        if (!(low.Contains("sky") || low.Contains("azure") || low.Contains("water") || low.Contains("ocean"))) continue;
                        found++;
                        if (sbR.Length < 1100)
                            sbR.Append('[').Append(n).Append(" e=").Append(r.enabled).Append(" m=").Append(r.sharedMaterial.name)
                              .Append(" sh=").Append(sn).Append(" ok=").Append(r.sharedMaterial.shader.isSupported)
                              .Append(" rq=").Append(r.sharedMaterial.renderQueue)
                              .Append(" pos=").Append(Vec(r.transform.position)).Append(" ext=").Append(Vec(r.bounds.extents)).Append(']');
                    }
                    PortLog.Stage("LIGHT_SKYWATER", "rendererCount=" + rends.Length + " matched=" + found + " " + sbR);
                }
                catch (System.Exception e) { PortLog.Warn("LIGHT_SW_ERR " + e.Message); }
            }
                try { DumpAzureSkyController(); }
                catch (System.Exception e) { PortLog.Warn("AZURE_DUMP_ERR " + e.Message); }
            }
            catch (System.Exception e)
            {
                PortLog.Warn("LIGHT_SNAP_FAIL " + e.Message);
            }
        }
    }
}
