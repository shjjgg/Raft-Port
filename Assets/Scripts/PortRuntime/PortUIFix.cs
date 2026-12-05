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
        int spriteFixed = 0;
        Sprite white = null;
        foreach (Image img in images)
        {
            if (img == null || img.sprite != null) continue;
            spriteNull++;
            // level0 导出后 752 个 Image 的 m_Sprite 全是 fileID 0（原版是运行时赋的），
            // 而 Sprite 的真实来源在 PC 包里没找到 —— 没有 sprite 的 Image 在 Unity 里
            // 一张都不画，玩家看到的按钮区就是空的，只能盲点。
            // 这里用内置白纹理兜一张，由 Image 自己的 color 决定最终颜色，
            // 至少让按钮、面板、输入框这些可交互区域重新变成看得见的色块。
            if (img.color.a <= 0.01f) continue;
            if (white == null)
            {
                var tex = Texture2D.whiteTexture;
                white = Sprite.Create(tex, new Rect(0, 0, tex.width, tex.height),
                    new Vector2(0.5f, 0.5f), 100f, 0, SpriteMeshType.FullRect);
                white.name = "PortWhiteSprite";
            }
            img.sprite = white;
            if (img.type == Image.Type.Sliced) img.type = Image.Type.Simple;
            img.SetAllDirty();
            spriteFixed++;
        }

        Debug.Log("[Port] UI_FIX texts=" + texts.Length + " hadFont=" + hadFont
            + " fontfixed=" + fixedCount + " builtin=" + (font == null ? "NULL" : font.name)
            + " images=" + images.Length + " spriteNull=" + spriteNull
            + " spritefixed=" + spriteFixed);
    }
}
