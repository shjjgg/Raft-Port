using System;
using System.IO;
using System.Reflection;
using System.Text;

public static class MonoHostSelfTest
{
    public static string Run()
    {
        StringBuilder sb = new StringBuilder();
        sb.AppendLine("PTR_SIZE=" + IntPtr.Size);
        sb.AppendLine("CORLIB=" + typeof(object).Assembly.FullName);

        string managedDir = Environment.GetEnvironmentVariable("RAFT_MANAGED_DIR");
        sb.AppendLine("MANAGED_DIR=" + managedDir);
        string raftPath = Path.Combine(managedDir ?? ".", "Assembly-CSharp.dll");
        sb.AppendLine("RAFT_PATH_EXISTS=" + File.Exists(raftPath));

        try
        {
            Assembly asm = Assembly.LoadFrom(raftPath);
            sb.AppendLine("ASM=" + asm.FullName);

            string[] names = { "ExtensionMethods", "BoidHelper", "RGD_Block" };
            foreach (string name in names)
            {
                Type t = asm.GetType(name, false);
                sb.AppendLine("TYPE_LOOSE " + name + "=" + (t == null ? "NULL" : t.FullName));
            }

            Type ext = asm.GetType("ExtensionMethods", true);
            sb.AppendLine("TYPE_STRICT ExtensionMethods=" + ext.FullName);

            MethodInfo biggest = ext.GetMethod(
                "BiggestOfValues",
                BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static,
                null,
                new[] { typeof(float), typeof(float), typeof(float), typeof(float) },
                null);
            sb.AppendLine("METHOD BiggestOfValues=" + (biggest == null ? "NULL" : biggest.ToString()));

            if (biggest != null)
            {
                object result = biggest.Invoke(null, new object[] { 1f, 7.5f, -2f, 3f });
                sb.AppendLine("INVOKE BiggestOfValues(1,7.5,-2,3)=" + result);
            }
        }
        catch (ReflectionTypeLoadException ex)
        {
            sb.AppendLine("REFLECTION_TYPE_LOAD_EX: " + ex.Message);
            if (ex.LoaderExceptions != null)
            {
                for (int i = 0; i < ex.LoaderExceptions.Length && i < 20; i++)
                {
                    Exception le = ex.LoaderExceptions[i];
                    sb.AppendLine("LOADER[" + i + "]=" + (le == null ? "null" : le.GetType().FullName + ": " + le.Message));
                }
            }
        }
        catch (Exception ex)
        {
            sb.AppendLine("EX=" + ex.GetType().FullName + ": " + ex.Message);
            for (Exception cur = ex.InnerException; cur != null; cur = cur.InnerException)
                sb.AppendLine("INNER=" + cur.GetType().FullName + ": " + cur.Message);
        }

        sb.AppendLine("SELFTEST_MANAGED_DONE");
        return sb.ToString();
    }
}
