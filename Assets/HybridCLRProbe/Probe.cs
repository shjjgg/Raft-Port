namespace RaftPort.HybridProbe
{
    // Minimal hot-update probe. It is compiled to HybridCLRProbe.dll by HybridCLR/Generate/All,
    // then loaded dynamically from Resources at runtime; this assembly is filtered out of the AOT player.
    public static class Probe
    {
        public static int Compute(int count)
        {
            int sum = 0;
            for (int i = 1; i <= count; i++)
            {
                sum = unchecked(sum + ((i * 31) ^ (i >> 1)));
            }
            return sum;
        }

        public static string Run()
        {
            return "HYBRIDCLR_PROBE_OK sum=" + Compute(64);
        }
    }
}
