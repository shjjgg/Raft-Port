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
    static readonly System.Collections.Generic.Dictionary<string, Sprite> s_cache
        = new System.Collections.Generic.Dictionary<string, Sprite>();

    static Sprite TryLoad(string n)
    {
        if (string.IsNullOrEmpty(n) || n.IndexOf('/') >= 0) return null;
        Sprite s;
        if (s_cache.TryGetValue(n, out s)) return s;
        try { s = Resources.Load<Sprite>("UISprites/" + n); } catch (Exception) { s = null; }
        if (s == null)
        {
            int idx = n.LastIndexOf(" (");
            if (idx > 0)
            {
                string baseName = n.Substring(0, idx);
                try { s = Resources.Load<Sprite>("UISprites/" + baseName); } catch (Exception) { s = null; }
            }
        }
        s_cache[n] = s;
        return s;
    }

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
        int namedFixed = 0;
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
            // 先按对象名去 Resources/UISprites 里找同名 Sprite。
            // 这 747 张 png 是从 PC 包里按 Sprite 对象导出来的，名字和原版一致，
            // 场景里的 Image 大多就用 GameObject 名当资源名。
            Sprite found = TryLoad(img.gameObject.name);
            if (found == null && img.transform.parent != null) found = TryLoad(img.transform.parent.name);
            if (found == null && img.transform.parent != null && img.transform.parent.parent != null)
                found = TryLoad(img.transform.parent.parent.name);
            if (found != null)
            {
                img.sprite = found;
                if (img.type == Image.Type.Sliced) img.type = Image.Type.Sliced;
                img.SetAllDirty();
                namedFixed++;
                continue;
            }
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
            + " spritefixed=" + spriteFixed + " namedfixed=" + namedFixed);
    }
}
