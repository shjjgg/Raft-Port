package com.raftport.monohost;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.util.Log;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

public class MainActivity extends Activity {
    private static final String TAG = "RaftMono64";

    static {
        System.loadLibrary("raftmonohost");
    }

    private native String runSelfTest(String filesDir);

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        TextView tv = new TextView(this);
        tv.setText("Raft Mono ARM64 host: starting...\n");
        tv.setTextColor(Color.rgb(20, 20, 20));
        tv.setBackgroundColor(Color.rgb(245, 245, 245));
        tv.setTypeface(Typeface.MONOSPACE);
        tv.setTextSize(11.0f);
        tv.setPadding(24, 24, 24, 24);
        ScrollView sv = new ScrollView(this);
        sv.addView(tv, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        setContentView(sv);

        StringBuilder out = new StringBuilder();
        try {
            File filesDir = getFilesDir();
            File managed = new File(filesDir, "managed");
            managed.mkdirs();
            new File(filesDir, "tmp").mkdirs();
            String[] names = getAssets().list("managed");
            int copied = 0;
            if (names != null) {
                for (String name : names) {
                    try (InputStream in = getAssets().open("managed/" + name);
                         OutputStream os = new FileOutputStream(new File(managed, name))) {
                        byte[] buf = new byte[65536];
                        int n;
                        while ((n = in.read(buf)) > 0) os.write(buf, 0, n);
                    }
                    copied++;
                }
            }
            out.append("Copied managed assets: ").append(copied).append("\n");
            String nativeLog = runSelfTest(filesDir.getAbsolutePath());
            out.append(nativeLog == null ? "(null native result)" : nativeLog);
        } catch (Throwable t) {
            out.append("HOST_EXCEPTION: ").append(Log.getStackTraceString(t));
        }

        final String text = out.toString();
        Log.i(TAG, text);
        tv.setText(text);
        try {
            FileOutputStream fo = new FileOutputStream(new File(getFilesDir(), "mono_host.log"));
            fo.write(text.getBytes("UTF-8"));
            fo.close();
        } catch (Throwable ignored) {
        }
    }
}
