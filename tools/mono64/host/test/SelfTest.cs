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
            float add = 1f + 7.5f;
            float[] values = { 1f, 7.5f, -2f, 3f };
            float directMax = values[0];
            for (int i = 1; i < values.Length; i++)
                if (values[i] > directMax) directMax = values[i];
            sb.AppendLine("FLOAT_ADD=" + add);
            sb.AppendLine("FLOAT_ARRAY_LEN=" + values.Length);
            sb.AppendLine("FLOAT_ARRAY_ITEMS=" + values[0] + "," + values[1] + "," + values[2] + "," + values[3]);
            sb.AppendLine("FLOAT_DIRECT_MAX=" + directMax);
        }
        catch (Exception ex)
        {
            sb.AppendLine("FLOAT_DIRECT_EX=" + ex.GetType().FullName + ": " + ex.Message);
        }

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
            {
                sb.AppendLine("METHOD BiggestOfValues(float[]) NOT_FOUND");
            }
            else
            {
                object one = biggest.Invoke(null, new object[] { new float[] { 7.5f } });
                object many = biggest.Invoke(null, new object[] { new float[] { 1f, 7.5f, -2f, 3f } });
                sb.AppendLine("INVOKE BiggestOfValues([7.5])=" + one + " type=" + (one == null ? "null" : one.GetType().FullName));
                sb.AppendLine("INVOKE BiggestOfValues(1,7.5,-2,3)=" + many + " type=" + (many == null ? "null" : many.GetType().FullName));
            }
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
