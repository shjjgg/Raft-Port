using UnityEditor;
using UnityEngine;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// 全量离线 APK 的纹理有损编码规则（仅 Android 平台覆盖）：
    /// - 法线贴图：ASTC 6x6（保法线精度），上限 2048
    /// - UI / Sprite：ASTC 4x4（保 UI 清晰），上限 2048；SDF 字体图集保原分辨率（上限 4096）
    /// - 其余 3D 颜色贴图：ASTC 10x10（每像素 1.28 bit，比 8x8 再省 36%，分辨率不变），上限 2048
    /// </summary>
    public class RaftFullTextureRules : AssetPostprocessor
    {
        public override uint GetVersion() { return 3; }

        void OnPreprocessTexture()
        {
            var ti = (TextureImporter)assetImporter;
            if (ti == null) return;
            if (assetPath.StartsWith("Assets/Scripts/")) return;

            var s = ti.GetPlatformTextureSettings("Android");
            s.overridden = true;

            if (ti.textureType == TextureImporterType.NormalMap)
            {
                s.format = TextureImporterFormat.ASTC_6x6;
                s.maxTextureSize = 2048;
                s.compressionQuality = 50;
            }
            else if (assetPath.Contains("SDF Atlas") || assetPath.Contains("SDF-Atlas"))
            {
                s.format = TextureImporterFormat.ASTC_4x4;
                s.maxTextureSize = 4096;
                s.compressionQuality = 50;
            }
            else if (ti.textureType == TextureImporterType.Sprite || assetPath.StartsWith("Assets/Sprite/"))
            {
                s.format = TextureImporterFormat.ASTC_4x4;
                s.maxTextureSize = 2048;
                s.compressionQuality = 50;
            }
            else
            {
                s.format = TextureImporterFormat.ASTC_10x10;
                s.maxTextureSize = 2048;
                s.compressionQuality = 40;
            }

            ti.SetPlatformTextureSettings(s);
            ti.textureCompression = TextureImporterCompression.Compressed;
        }
    }
}
