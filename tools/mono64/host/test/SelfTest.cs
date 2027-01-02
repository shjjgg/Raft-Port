using System;
using System.Reflection;
using System.Text;

public static class MonoHostSelfTest
{
    public static string Run()
    {
        StringBuilder sb = new StringBuilder();
        sb.AppendLine("PTR_SIZE=" + IntPtr.Size);
        sb.AppendLine("OS=" + Environment.OSVersion);
        sb.AppendLine("CORLIB=" + typeof(object).Assembly.FullName);

        try
        {
            Assembly[] loaded = AppDomain.CurrentDomain.GetAssemblies();
            sb.AppendLine("LOADED_ASSEMBLIES=" + loaded.Length);
        }
        catch (Exception ex)
        {
            sb.AppendLine("ENUM_ASM_EX=" + ex.GetType().FullName + ": " + ex.Message);
        }

        try
        {
            string[] names = { "ExtensionMethods", "BoidHelper", "RGD_Block" };
            foreach (string name in names)
            {
                Type t = Type.GetType(name + ",Assembly-CSharp", false);
                sb.AppendLine("TYPE_LOOSE " + name + "=" + (t == null ? "NULL" : t.FullName));
            }

            Type ext = Type.GetType("ExtensionMethods,Assembly-CSharp", true);
            sb.AppendLine("TYPE_STRICT ExtensionMethods=" + ext.FullName);

            MethodInfo[] methods = ext.GetMethods(
                BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static | BindingFlags.Instance);
            MethodInfo biggest = null;
            foreach (MethodInfo m in methods)
            {
                if (m.Name != "BiggestOfValues") continue;
                sb.AppendLine("FOUND_METHOD=" + m.ToString());
                ParameterInfo[] ps = m.GetParameters();
                if (ps.Length == 1 && ps[0].ParameterType == typeof(float[]))
                    biggest = m;
            }

            if (biggest == null)
                sb.AppendLine("METHOD BiggestOfValues(float[]) NOT_FOUND");
            else
                sb.AppendLine("INVOKE BiggestOfValues(1,7.5,-2,3)=" +
                    biggest.Invoke(null, new object[] { new float[] { 1f, 7.5f, -2f, 3f } }));
        }
        catch (ReflectionTypeLoadException ex)
        {
            sb.AppendLine("REFLECTION_TYPE_LOAD_EX: " + ex.Message);
            if (ex.LoaderExceptions != null)
            {
                for (int i = 0; i < ex.LoaderExceptions.Length && i < 30; i++)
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
