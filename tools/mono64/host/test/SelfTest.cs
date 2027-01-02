using System;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Runtime.Serialization.Formatters.Binary;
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
            sb.AppendLine("TOSTRING_F2_751=" + Safe(() => 7.51f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("TOSTRING_G_12345=" + Safe(() => 1.2345f.ToString("G", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("STRING_FORMAT=" + Safe(() => string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0:R}", add)));
            sb.AppendLine("DOUBLE_BITS=" + DoubleBitsHex(7.5));
            sb.AppendLine("DOUBLE_TOSTRING=" + Safe(() => 7.5.ToString("R", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("ECVT_CASES=" + Safe(() =>
                7.5f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                1.2345f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                9.999f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                1234.5f.ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                0.001f.ToString("E2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                7.5.ToString("F2", System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine("PARSE_BITS=" + FloatBitsHex(float.Parse("7.5", System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture)));
            decimal dec = (decimal)7.5f;
            sb.AppendLine("DECIMAL_TOSTRING=" + Safe(() => dec.ToString(System.Globalization.CultureInfo.InvariantCulture)));
            sb.AppendLine(NumberFormatterProbe());
        }
        catch (Exception ex)
        {
            sb.AppendLine("FLOAT_DIRECT_EX=" + ex.GetType().FullName + ": " + ex.Message);
        }

        try
        {
            BinaryProbePayload payload = new BinaryProbePayload
            {
                Label = "raft-settings-probe",
                Count = 3,
                Values = new float[] { 1f, 7.5f, -2.25f }
            };

            BinaryFormatter formatter = new BinaryFormatter();
            MemoryStream stream = new MemoryStream();
            formatter.Serialize(stream, payload);
            byte[] serialized = stream.ToArray();
            stream.Dispose();

            MemoryStream input = new MemoryStream(serialized);
            BinaryProbePayload copy = (BinaryProbePayload)formatter.Deserialize(input);
            input.Dispose();

            bool roundTripOk = copy != null &&
                copy.Label == payload.Label &&
                copy.Count == payload.Count &&
                copy.Values != null &&
                copy.Values.Length == payload.Values.Length &&
                copy.Values[0] == payload.Values[0] &&
                copy.Values[1] == payload.Values[1] &&
                copy.Values[2] == payload.Values[2];

            sb.AppendLine("BINARY_FORMAT_LEN=" + serialized.Length);
            sb.AppendLine("BINARY_FORMAT_ROUNDTRIP=" + (roundTripOk ? "OK" : "MISMATCH"));
            sb.AppendLine("BINARY_FORMAT_VALUES=" +
                Safe(() => copy.Values[0].ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                    copy.Values[1].ToString("F2", System.Globalization.CultureInfo.InvariantCulture) + "|" +
                    copy.Values[2].ToString("F2", System.Globalization.CultureInfo.InvariantCulture)));
        }
        catch (Exception ex)
        {
            sb.AppendLine("BINARY_FORMAT_EX=" + ex.GetType().FullName + ": " + ex.Message);
            for (Exception cur = ex.InnerException; cur != null; cur = cur.InnerException)
                sb.AppendLine("BINARY_FORMAT_INNER=" + cur.GetType().FullName + ": " + cur.Message);
        }

        sb.AppendLine(RaftSettingsFormatterProbe());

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

    [Serializable]
    sealed class BinaryProbePayload
    {
        public string Label;
        public int Count;
        public float[] Values;
    }

    static string RaftSettingsFormatterProbe()
    {
        StringBuilder p = new StringBuilder();
        string file = null;

        try
        {
            string managedDir = Environment.GetEnvironmentVariable("RAFT_MANAGED_DIR");
            if (string.IsNullOrEmpty(managedDir)) managedDir = ".";
            string dllPath = Path.Combine(managedDir, "Assembly-CSharp.dll");
            p.AppendLine("RAFT_SETTINGS_DLL_EXISTS=" + File.Exists(dllPath));

            Assembly raft = Assembly.LoadFrom(dllPath);
            Type settingsType = raft.GetType("RGD_Settings", true);
            object settings = Activator.CreateInstance(settingsType);

            object graphics = FieldValue(settings, "graphics");
            object audio = FieldValue(settings, "audio");
            object general = FieldValue(settings, "general");

            SetFieldValue(graphics, "fpsIndex", 3);
            SetFieldValue(graphics, "brightness", 0.25f);
            SetFieldValue(audio, "masterVolume", 0.75f);
            SetFieldValue(general, "autoSave", false);

            object expectedFps = FieldValue(graphics, "fpsIndex");
            object expectedBrightness = FieldValue(graphics, "brightness");
            object expectedShadow = FieldValue(graphics, "shadowType");
            object expectedVolume = FieldValue(audio, "masterVolume");
            object expectedAutoSave = FieldValue(general, "autoSave");

            string home = Environment.GetEnvironmentVariable("HOME");
            if (string.IsNullOrEmpty(home)) home = Path.GetTempPath();
            file = Path.Combine(home, "raft-mono-settings-probe.rgd");

            BinaryFormatter formatter = new BinaryFormatter();
            FileStream writeStream = File.Create(file);
            try
            {
                formatter.Serialize(writeStream, settings);
            }
            finally
            {
                writeStream.Close();
            }

            p.AppendLine("RAFT_SETTINGS_FILE_LEN=" + new FileInfo(file).Length);

            object loaded;
            FileStream readStream = File.OpenRead(file);
            try
            {
                loaded = formatter.Deserialize(readStream);
            }
            finally
            {
                readStream.Close();
            }

            object loadedGraphics = FieldValue(loaded, "graphics");
            object loadedAudio = FieldValue(loaded, "audio");
            object loadedGeneral = FieldValue(loaded, "general");

            object actualFps = FieldValue(loadedGraphics, "fpsIndex");
            object actualBrightness = FieldValue(loadedGraphics, "brightness");
            object actualShadow = FieldValue(loadedGraphics, "shadowType");
            object actualVolume = FieldValue(loadedAudio, "masterVolume");
            object actualAutoSave = FieldValue(loadedGeneral, "autoSave");

            bool roundTripOk =
                Equals(expectedFps, actualFps) &&
                Equals(expectedBrightness, actualBrightness) &&
                Equals(expectedShadow, actualShadow) &&
                Equals(expectedVolume, actualVolume) &&
                Equals(expectedAutoSave, actualAutoSave);

            p.AppendLine("RAFT_SETTINGS_ROUNDTRIP=" + (roundTripOk ? "OK" : "MISMATCH"));
            p.AppendLine("RAFT_SETTINGS_VALUES=fps=" + Convert.ToString(actualFps, System.Globalization.CultureInfo.InvariantCulture) +
                " brightness=" + Convert.ToString(actualBrightness, System.Globalization.CultureInfo.InvariantCulture) +
                " shadow=" + Convert.ToString(actualShadow, System.Globalization.CultureInfo.InvariantCulture) +
                " volume=" + Convert.ToString(actualVolume, System.Globalization.CultureInfo.InvariantCulture) +
                " autoSave=" + Convert.ToString(actualAutoSave, System.Globalization.CultureInfo.InvariantCulture));
        }
        catch (ReflectionTypeLoadException ex)
        {
            p.AppendLine("RAFT_SETTINGS_TYPELOAD_EX=" + ex.GetType().FullName + ": " + ex.Message);
            if (ex.LoaderExceptions != null)
            {
                for (int i = 0; i < ex.LoaderExceptions.Length && i < 20; i++)
                {
                    Exception le = ex.LoaderExceptions[i];
                    p.AppendLine("RAFT_SETTINGS_LOADER[" + i + "]=" + (le == null ? "null" : le.GetType().FullName + ": " + le.Message));
                }
            }
        }
        catch (Exception ex)
        {
            p.AppendLine("RAFT_SETTINGS_EX=" + ex.GetType().FullName + ": " + ex.Message);
            for (Exception cur = ex.InnerException; cur != null; cur = cur.InnerException)
                p.AppendLine("RAFT_SETTINGS_INNER=" + cur.GetType().FullName + ": " + cur.Message);
        }
        finally
        {
            if (file != null)
            {
                try { File.Delete(file); } catch { }
            }
        }

        return p.ToString().TrimEnd();
    }

    static object FieldValue(object obj, string name)
    {
        if (obj == null) throw new ArgumentNullException(nameof(obj));
        FieldInfo field = obj.GetType().GetField(name,
            BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Instance);
        if (field == null) throw new MissingFieldException(obj.GetType().FullName, name);
        return field.GetValue(obj);
    }

    static void SetFieldValue(object obj, string name, object value)
    {
        if (obj == null) throw new ArgumentNullException(nameof(obj));
        FieldInfo field = obj.GetType().GetField(name,
            BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Instance);
        if (field == null) throw new MissingFieldException(obj.GetType().FullName, name);
        field.SetValue(obj, value);
    }

    static string NumberFormatterProbe()
    {
        StringBuilder p = new StringBuilder();
        try
        {
            Type nfType = Type.GetType("System.NumberFormatter,mscorlib");
            if (nfType == null) return "NF_TYPE=NULL";

            const BindingFlags all = BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Static | BindingFlags.Instance;
            p.AppendLine("NF_TYPE=" + nfType.FullName);

            string[] pointerFields =
            {
                "MantissaBitsTable", "TensExponentTable", "DigitLowerTable",
                "DigitUpperTable", "TenPowersList", "DecHexDigits"
            };
            IntPtr mantissa = IntPtr.Zero;
            IntPtr tens = IntPtr.Zero;
            foreach (string name in pointerFields)
            {
                FieldInfo fi = nfType.GetField(name, all);
                object boxed = fi == null ? null : fi.GetValue(null);
                IntPtr ptr = PointerToIntPtr(boxed);
                p.AppendLine("NF_PTR " + name + "=" + ptr.ToString("X16"));
                if (name == "MantissaBitsTable") mantissa = ptr;
                if (name == "TensExponentTable") tens = ptr;
            }

            double value = 7.5;
            long bits = BitConverter.DoubleToInt64Bits(value);
            int exponent = (int)(bits >> 52) & 0x7ff;
            p.AppendLine("NF_INPUT_BITS=" + bits.ToString("X16") + " E=" + exponent);
            if (mantissa != IntPtr.Zero)
                p.AppendLine("NF_TABLE_MANTISSA_E=" + Marshal.ReadInt64(mantissa, exponent * 8).ToString("X16"));
            if (tens != IntPtr.Zero)
                p.AppendLine("NF_TABLE_TENS_E=" + Marshal.ReadInt32(tens, exponent * 4));

            object instance = Activator.CreateInstance(
                nfType,
                BindingFlags.NonPublic | BindingFlags.Instance,
                null,
                new object[] { System.Threading.Thread.CurrentThread },
                System.Globalization.CultureInfo.InvariantCulture);

            MethodInfo init = null;
            foreach (MethodInfo m in nfType.GetMethods(all))
            {
                ParameterInfo[] ps = m.GetParameters();
                if (m.Name == "Init" && ps.Length == 3 &&
                    ps[0].ParameterType == typeof(string) &&
                    ps[1].ParameterType == typeof(double) &&
                    ps[2].ParameterType == typeof(int))
                {
                    init = m;
                    break;
                }
            }
            if (init == null) return p.AppendLine("NF_INIT=NOT_FOUND").ToString();

            init.Invoke(instance, new object[] { "F2", value, 15 });
            foreach (string name in new[] { "_digitsLen", "_offset", "_decPointPos", "_val1", "_val2", "_val3", "_val4", "_positive", "_specifier", "_precision" })
            {
                FieldInfo fi = nfType.GetField(name, all);
                object v = fi == null ? "<missing>" : fi.GetValue(instance);
                p.AppendLine("NF_STATE " + name + "=" + (v == null ? "null" : v.ToString()));
            }

            MethodInfo format = null;
            foreach (MethodInfo m in nfType.GetMethods(all))
            {
                ParameterInfo[] ps = m.GetParameters();
                if (m.Name == "NumberToString" && ps.Length == 2 &&
                    ps[0].ParameterType == typeof(string) &&
                    typeof(System.Globalization.NumberFormatInfo).IsAssignableFrom(ps[1].ParameterType))
                {
                    format = m;
                    break;
                }
            }
            if (format != null)
            {
                object output = format.Invoke(instance, new object[] { "F2", System.Globalization.NumberFormatInfo.InvariantInfo });
                p.AppendLine("NF_DIRECT_OUTPUT=" + output);
            }
            else
            {
                p.AppendLine("NF_FORMAT_METHOD=NOT_FOUND");
            }
        }
        catch (Exception ex)
        {
            p.AppendLine("NF_PROBE_EX=" + ex.GetType().FullName + ": " + ex.Message);
            for (Exception cur = ex.InnerException; cur != null; cur = cur.InnerException)
                p.AppendLine("NF_INNER=" + cur.GetType().FullName + ": " + cur.Message);
        }
        return p.ToString().TrimEnd();
    }

    static IntPtr PointerToIntPtr(object boxed)
    {
        if (boxed == null) return IntPtr.Zero;
        if (boxed is IntPtr p) return p;
        FieldInfo fi = boxed.GetType().GetField("_ptr", BindingFlags.NonPublic | BindingFlags.Instance | BindingFlags.Public);
        if (fi != null)
        {
            object v = fi.GetValue(boxed);
            if (v is IntPtr ip) return ip;
        }
        return IntPtr.Zero;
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
