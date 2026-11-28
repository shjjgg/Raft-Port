// Android / IL2CPP 剖面里没有 System.Web，原版 Raft_Network 用它做 URL 编解码。
// 这里按 .NET Framework 4.x HttpUtility 的公开行为补一个最小实现（只覆盖被用到的两个方法）。
namespace System.Web
{
    public static class HttpUtility
    {
        // .NET Framework 的 UrlEncode 不编码的 ASCII 集合：字母数字 + "-_.!*()" ，空格写成 '+'
        private static bool IsSafe(char c)
        {
            return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')
                || c == '-' || c == '_' || c == '.' || c == '!' || c == '*' || c == '(' || c == ')';
        }

        public static string UrlEncode(string str)
        {
            if (str == null) return null;
            var sb = new System.Text.StringBuilder(str.Length);
            foreach (char ch in str)
            {
                if (ch == ' ') { sb.Append('+'); continue; }
                if (IsSafe(ch)) { sb.Append(ch); continue; }
                // 非安全字符按 UTF-8 逐字节转 %XX（与原版一致：代理对会被展开成多个字节）
                foreach (byte b in System.Text.Encoding.UTF8.GetBytes(ch.ToString()))
                {
                    sb.Append('%').Append(b.ToString("X2"));
                }
            }
            return sb.ToString();
        }

        public static string UrlDecode(string str)
        {
            if (str == null) return null;
            var sb = new System.Text.StringBuilder(str.Length);
            for (int i = 0; i < str.Length; i++)
            {
                char ch = str[i];
                if (ch == '+') { sb.Append(' '); continue; }
                if (ch == '%' && i + 2 < str.Length
                    && TryHex(str[i + 1], out int hi) && TryHex(str[i + 2], out int lo))
                {
                    sb.Append((char)((hi << 4) | lo));
                    i += 2;
                    continue;
                }
                sb.Append(ch);
            }
            // 逐字节收集的 %XX 需要用 UTF-8 还原
            return System.Text.Encoding.UTF8.GetString(System.Text.Encoding.UTF8.GetBytes(sb.ToString()));
        }

        private static bool TryHex(char c, out int v)
        {
            v = 0;
            if (c >= '0' && c <= '9') { v = c - '0'; return true; }
            if (c >= 'a' && c <= 'f') { v = c - 'a' + 10; return true; }
            if (c >= 'A' && c <= 'F') { v = c - 'A' + 10; return true; }
            return false;
        }
    }
}
