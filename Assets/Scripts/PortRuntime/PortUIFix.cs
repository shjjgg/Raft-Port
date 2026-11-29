// Port: 菜单只有色块、没有一个字 —— 根掉在 UGUI 的 legacy Text 上。
// 重导后的 level0 里 495 个 Text 组件的 m_FontData.m_Font 全是 {fileID: 0}，
// Text 拿不到 Font 就不进任何网格，屏幕上看过去就只剩 Image 的纯色矩形。
// TMP 那 4 个组件是另一回事（字体资产已经单独修好）。
// 这里在启动后扫一遍全场景 Text，把缺的字体补成 Unity 内置 Arial。
using System;
using UnityEngine;
using UnityEngine.UI;

public static class PortUIFix
{
    static bool s_done;

    public static void Apply()
    {
        if (s_done) return;
        s_done = true;

        Font font = null;
        try { font = Resources.GetBuiltinResource<Font>("Arial.ttf"); } catch (Exception) { }
        if (font == null)
        {
            try { font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf"); } catch (Exception) { }
        }

        Text[] texts = Resources.FindObjectsOfTypeAll<Text>();
        int fixedCount = 0;
        int hadFont = 0;
        if (font != null)
        {
            foreach (Text t in texts)
            {
                if (t == null) continue;
                if (t.font != null) { hadFont++; continue; }
                t.font = font;
                t.SetAllDirty();
                fixedCount++;
            }
        }

        Image[] images = Resources.FindObjectsOfTypeAll<Image>();
        int spriteNull = 0;
        foreach (Image img in images)
        {
            if (img != null && img.sprite == null) spriteNull++;
        }

        Debug.Log("[Port] UI_FIX texts=" + texts.Length + " hadFont=" + hadFont
            + " fontfixed=" + fixedCount + " builtin=" + (font == null ? "NULL" : font.name)
            + " images=" + images.Length + " spriteNull=" + spriteNull);
    }
}
