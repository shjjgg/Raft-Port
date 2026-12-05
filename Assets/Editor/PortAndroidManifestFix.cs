// 构建期修正生成的 AndroidManifest.xml 的朝向。
//
// 真机日志（r93）：
//   ORIENT set LandscapeLeft, now=Portrait size=1080x2358
// 运行时 Screen.orientation 赋值完全无效，说明 Manifest 里把 activity 锁死成
// portrait 了。Unity 2021.3 对 Android 16 上 ProjectSettings.defaultScreenOrientation
// 的落地不可靠，所以这里直接在 Gradle 生成完 Manifest 之后改写。
using System.IO;
using System.Text.RegularExpressions;
using UnityEditor.Android;

public class PortAndroidManifestFix : IPostGenerateGradleAndroidProject
{
    public int callbackOrder => 10;

    public void OnPostGenerateGradleAndroidProject(string path)
    {
        string manifest = Path.Combine(path, "src/main/AndroidManifest.xml");
        if (!File.Exists(manifest)) return;
        string text = File.ReadAllText(manifest);

        const string WANT = "android:screenOrientation=\"sensorLandscape\"";
        if (Regex.IsMatch(text, "android:screenOrientation=\"[^\"]*\""))
        {
            text = Regex.Replace(text, "android:screenOrientation=\"[^\"]*\"", WANT);
        }
        else
        {
            // 没有该属性：给 UnityPlayerActivity 补一个
            string marker = "<activity android:name=\"com.unity3d.player.UnityPlayerActivity\"";
            if (text.Contains(marker))
            {
                text = text.Replace(marker, marker + " " + WANT);
            }
            else
            {
                int at = text.IndexOf("<activity");
                if (at >= 0) text = text.Insert(at + "<activity".Length, " " + WANT);
            }
        }
        File.WriteAllText(manifest, text);
        UnityEngine.Debug.Log("[Port] AndroidManifest screenOrientation -> sensorLandscape (" + path + ")");
    }
}
