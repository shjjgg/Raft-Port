public static class MonoHostSelfTest
{
    public static string Run()
    {
        long sum = 0;
        for (int i = 0; i < 100000; i++)
        {
            sum += i;
        }
        return "PTR_SIZE=" + System.IntPtr.Size + ";SUM=" + sum + ";CORLIB=" + typeof(object).Assembly.FullName;
    }
}
