using UnityEditor;
using UnityEngine;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// 资产「有损编码」口径的导入规则（只作用于从 assets-v1 解包出来的目录）：
    ///   - 纹理：Android 平台覆盖 → ASTC 6x6（有损块压缩）；Sprite/UI（4x4 保清晰）
    ///   - 上限 2048（沿用导出 meta 的 maxTextureSize）
    /// 仅在首次导入时触发（CI 上 Library 冷启动）。
    /// </summary>
    public class RaftBundleTextureRules : AssetPostprocessor
    {
        static bool IsBundleAsset(string path)
        {
            // 仓库自有脚本/插件不碰；其余解包目录全部按规则处理
            return path.StartsWith("Assets/Texture2D/")
                || path.StartsWith("Assets/Texture2DArray/")
                || path.StartsWith("Assets/Cubemap/")
                || path.StartsWith("Assets/Sprite/");
        }

        void OnPreprocessTexture()
        {
            if (!IsBundleAsset(assetPath)) return;

            var ti = (TextureImporter)assetImporter;
            bool ui = ti.textureType == TextureImporterType.Sprite || assetPath.Contains("/UI/");
            var fmt = ui ? TextureImporterFormat.ASTC_4x4 : TextureImporterFormat.ASTC_6x6;

            var s = ti.GetPlatformTextureSettings("Android");
            s.overridden = true;
            s.format = fmt;
            s.maxTextureSize = 2048;
            s.compressionQuality = 50;
            ti.SetPlatformTextureSettings(s);
            ti.textureCompression = TextureImporterCompression.Compressed;
        }
    }
}