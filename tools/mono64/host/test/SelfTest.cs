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
            sb.AppendLine("FLOAT_ADD_INV=" + add.ToString("R", System.Globalization.CultureInfo.InvariantCulture));
            sb.AppendLine("FLOAT_ADD_BITS=" + FloatBitsHex(add));
            sb.AppendLine("FLOAT_CONST_BITS=" + FloatBitsHex(7.5f));
            sb.AppendLine("FLOAT_ARRAY_LEN=" + values.Length);
            sb.AppendLine("FLOAT_ARRAY_ITEMS=" + values[0] + "," + values[1] + "," + values[2] + "," + values[3]);
            sb.AppendLine("FLOAT_ARRAY_BITS=" + FloatBitsHex(values[0]) + "," + FloatBitsHex(values[1]) + "," + FloatBitsHex(values[2]) + "," + FloatBitsHex(values[3]));
            sb.AppendLine("FLOAT_DIRECT_MAX=" + directMax);
            sb.AppendLine("FLOAT_DIRECT_MAX_BITS=" + FloatBitsHex(directMax));
            sb.AppendLine("FLOAT_CMP_7_5=" + (directMax == 7.5f ? 1 : 0));

            sb.AppendLine("F2I_POS=" + FloatToIntTrunc(7.5f));
            sb.AppendLine("F2I_NEG=" + FloatToIntTrunc(-2.9f));
            sb.AppendLine("F2I_ADD=" + FloatToIntTrunc(add));
            sb.AppendLine("CONVERT_I32_7_5=" + Convert.ToInt32(7.5f, System.Globalization.CultureInfo.InvariantCulture));
            sb.AppendLine("MATH_FLOOR=" + FloatToIntTrunc((float)Math.Floor(7.9f)));
            sb.AppendLine("MATH_CEIL=" + FloatToIntTrunc((float)Math.Ceiling(7.1f)));
            sb.AppendLine("MATH_ROUND=" + FloatToIntTrunc((float)Math.Round(7.5f, MidpointRounding.ToEven)));
            sb.AppendLine("TOSTRING_F2=" + Safe(() => 7.5f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("STRING_FORMAT=" + Safe(() => string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0:R}", add)));
            sb.AppendLine("DOUBLE_BITS=" + DoubleBitsHex(7.5));
            sb.AppendLine("DOUBLE_TOSTRING=" + Safe(() => 7.5.ToString("R", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("PARSE_BITS=" + FloatBitsHex(float.Parse("7.5", System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture)));
            decimal dec = (decimal)7.5f;
            sb.AppendLine("DECIMAL_TOSTRING=" + Safe(() => dec.ToString(System.Globalization.CultureInfo.InvariantCulture)));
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
                sb.AppendLine("INVOKE_BITS BiggestOfValues([7.5])=" + ObjectFloatBitsHex(one));
                sb.AppendLine("INVOKE BiggestOfValues(1,7.5,-2,3)=" + many + " type=" + (many == null ? "null" : many.GetType().FullName));
                sb.AppendLine("INVOKE_BITS BiggestOfValues(1,7.5,-2,3)=" + ObjectFloatBitsHex(many));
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

    static string FloatBitsHex(float value)
    {
        byte[] bytes = BitConverter.GetBytes(value);
        int bits = BitConverter.ToInt32(bytes, 0);
        return "0x" + bits.ToString("X8", System.Globalization.CultureInfo.InvariantCulture);
    }

    static string DoubleBitsHex(double value)
    {
        byte[] bytes = BitConverter.GetBytes(value);
        long bits = BitConverter.ToInt64(bytes, 0);
        return "0x" + bits.ToString("X16", System.Globalization.CultureInfo.InvariantCulture);
    }

    static int FloatToIntTrunc(float value)
    {
        return (int)value;
    }

    static string Safe(Func<string> action)
    {
        try { return action(); }
        catch (Exception ex) { return "EX:" + ex.GetType().Name + ":" + ex.Message; }
    }

    static string ObjectFloatBitsHex(object value)
    {
        if (value == null) return "NULL";
        try
        {
            return FloatBitsHex(Convert.ToSingle(value, System.Globalization.CultureInfo.InvariantCulture));
        }
        catch (Exception ex)
        {
            return "EX:" + ex.GetType().Name;
        }
    }
}
