using UnityEditor;
using UnityEngine;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// 全量离线 APK 的纹理有损编码规则（仅 Android 平台覆盖，分辨率不降级、不砍任何贴图）：
    /// - UI / Sprite / SDF 字体图集 / 物品图标 / Logo：ASTC 4x4（保文字与图标绝对锐利）
    /// - 法线贴图：ASTC 8x8（保凹凸细节，较 6x6 省 44% 体积）
    /// - 其余 3D 世界颜色贴图：ASTC 12x12（每像素 0.89 bit，2K/1K 分辨率原样保留）
    /// </summary>
    public class RaftFullTextureRules : AssetPostprocessor
    {
        public override uint GetVersion() { return 4; }

        void OnPreprocessTexture()
        {
            var ti = (TextureImporter)assetImporter;
            if (ti == null) return;
            if (assetPath.StartsWith("Assets/Scripts/")) return;

            var s = ti.GetPlatformTextureSettings("Android");
            s.overridden = true;
            string lower = assetPath.ToLowerInvariant();

            bool isUiOrIcon =
                assetPath.Contains("SDF Atlas") || assetPath.Contains("SDF-Atlas") ||
                ti.textureType == TextureImporterType.Sprite ||
                assetPath.StartsWith("Assets/Sprite/") ||
                lower.Contains("icon") || lower.Contains("hud") || lower.Contains("logo") ||
                lower.Contains("/ui/") || lower.StartsWith("assets/ui/");

            if (ti.textureType == TextureImporterType.NormalMap)
            {
                s.format = TextureImporterFormat.ASTC_8x8;
                s.maxTextureSize = 2048;
                s.compressionQuality = 40;
            }
            else if (isUiOrIcon)
            {
                s.format = TextureImporterFormat.ASTC_4x4;
                s.maxTextureSize = assetPath.Contains("SDF Atlas") || assetPath.Contains("SDF-Atlas") ? 4096 : 2048;
                s.compressionQuality = 50;
            }
            else
            {
                s.format = TextureImporterFormat.ASTC_12x12;
                s.maxTextureSize = 2048;
                s.compressionQuality = 40;
            }

            ti.SetPlatformTextureSettings(s);
            ti.textureCompression = TextureImporterCompression.Compressed;
        }
    }
}
