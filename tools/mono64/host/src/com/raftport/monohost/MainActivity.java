package com.raftport.monohost;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

public class MainActivity extends Activity {
    private TextView statusView;

    private native void nativeInitLog(String internalPath, String externalPath, String stdioPath);
    private native String runSelfTest(String filesDir);

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        HostLog.init(getApplicationContext());
        HostLog.i("Activity onCreate");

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
        statusView = tv;

        StringBuilder ui = new StringBuilder();
        try {
            System.loadLibrary("raftmonohost");
            HostLog.i("libraftmonohost loaded");
            nativeInitLog(
                    HostLog.getInternalLogFile().getAbsolutePath(),
                    HostLog.getExternalLogFile() != null
                            ? HostLog.getExternalLogFile().getAbsolutePath() : null,
                    HostLog.getStdioLogFile().getAbsolutePath());
        } catch (Throwable t) {
            HostLog.e("NATIVE_LOG_INIT_FAIL", t);
            ui.append("NATIVE_LOG_INIT_FAIL: ").append(t).append('\n');
        }

        try {
            File filesDir = getFilesDir();
            File managed = new File(filesDir, "managed");
            managed.mkdirs();
            new File(filesDir, "tmp").mkdirs();

            HostLog.i("copy managed assets begin");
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
            HostLog.i("copy managed assets end count=" + copied);
            ui.append("Copied managed assets: ").append(copied).append("\n");

            HostLog.i("before native runSelfTest");
            String nativeLog = runSelfTest(filesDir.getAbsolutePath());
            HostLog.i("after native runSelfTest returned=" + (nativeLog != null ? nativeLog.length() : 0));
            ui.append(nativeLog == null ? "(null native result)" : nativeLog);
        } catch (Throwable t) {
            HostLog.e("HOST_EXCEPTION", t);
            ui.append("HOST_EXCEPTION: ").append(t).append('\n');
        }

        String downloadLocation;
        try {
            downloadLocation = HostLog.exportCurrentToDownloads();
        } catch (Throwable t) {
            HostLog.e("DOWNLOAD_EXPORT_FAIL", t);
            downloadLocation = "DOWNLOAD_EXPORT_FAIL=" + t;
        }

        StringBuilder locations = new StringBuilder();
        locations.append('\n');
        locations.append("LOG_INTERNAL=").append(HostLog.getInternalLogFile().getAbsolutePath()).append('\n');
        if (HostLog.getExternalLogFile() != null) {
            locations.append("LOG_EXTERNAL=").append(HostLog.getExternalLogFile().getAbsolutePath()).append('\n');
        } else {
            locations.append("LOG_EXTERNAL_UNAVAILABLE\n");
        }
        locations.append("LOG_STDIO=").append(HostLog.getStdioLogFile().getAbsolutePath()).append('\n');
        locations.append(downloadLocation).append('\n');

        String finalText = ui.append(locations).toString();
        HostLog.i("UI_DONE\n" + locations);
        tv.setText(finalText);
    }
}
