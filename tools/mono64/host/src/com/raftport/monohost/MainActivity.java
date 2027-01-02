package com.raftport.monohost;

import android.app.Activity;
import android.content.ContentValues;
import android.net.Uri;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.provider.MediaStore;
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
    private static final String LOG_NAME = "mono_host.log";
    private static final String DOWNLOAD_NAME = "RaftMono64Host.log";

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

        byte[] utf8;
        try {
            utf8 = out.toString().getBytes("UTF-8");
        } catch (Throwable t) {
            utf8 = out.toString().getBytes();
        }

        StringBuilder locations = new StringBuilder();
        writeInternalLog(utf8, locations);
        writeExternalLog(utf8, locations);
        writeDownloadLog(utf8, locations);

        String finalText = out.toString() + "\n" + locations;
        Log.i(TAG, finalText);
        tv.setText(finalText);
    }

    private void writeInternalLog(byte[] data, StringBuilder locations) {
        File file = new File(getFilesDir(), LOG_NAME);
        try (FileOutputStream fo = new FileOutputStream(file)) {
            fo.write(data);
            fo.flush();
            locations.append("LOG_INTERNAL=").append(file.getAbsolutePath()).append("\n");
        } catch (Throwable t) {
            locations.append("LOG_INTERNAL_FAIL=").append(t).append("\n");
        }
    }

    private void writeExternalLog(byte[] data, StringBuilder locations) {
        File dir = getExternalFilesDir(null);
        if (dir == null) {
            locations.append("LOG_EXTERNAL_UNAVAILABLE\n");
            return;
        }
        try {
            if (!dir.exists() && !dir.mkdirs()) {
                locations.append("LOG_EXTERNAL_MKDIRS_FAIL=").append(dir.getAbsolutePath()).append("\n");
                return;
            }
            File file = new File(dir, LOG_NAME);
            try (FileOutputStream fo = new FileOutputStream(file)) {
                fo.write(data);
                fo.flush();
            }
            locations.append("LOG_EXTERNAL=").append(file.getAbsolutePath()).append("\n");
        } catch (Throwable t) {
            locations.append("LOG_EXTERNAL_FAIL=").append(t).append("\n");
        }
    }

    private void writeDownloadLog(byte[] data, StringBuilder locations) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            locations.append("LOG_DOWNLOAD_SKIP=requires Android 10+\n");
            return;
        }

        Uri uri = null;
        try {
            ContentValues values = new ContentValues();
            values.put(MediaStore.Downloads.DISPLAY_NAME, DOWNLOAD_NAME);
            values.put(MediaStore.Downloads.MIME_TYPE, "text/plain");
            values.put(MediaStore.Downloads.RELATIVE_PATH, "Download/");
            values.put(MediaStore.Downloads.IS_PENDING, 1);

            uri = getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) {
                locations.append("LOG_DOWNLOAD_INSERT_NULL\n");
                return;
            }

            try (OutputStream os = getContentResolver().openOutputStream(uri)) {
                if (os == null) throw new IllegalStateException("openOutputStream returned null");
                os.write(data);
                os.flush();
            }

            ContentValues done = new ContentValues();
            done.put(MediaStore.Downloads.IS_PENDING, 0);
            getContentResolver().update(uri, done, null, null);
            locations.append("LOG_DOWNLOAD=Download/").append(DOWNLOAD_NAME)
                     .append(" uri=").append(uri).append("\n");
        } catch (Throwable t) {
            locations.append("LOG_DOWNLOAD_FAIL=").append(t).append("\n");
            if (uri != null) {
                try { getContentResolver().delete(uri, null, null); } catch (Throwable ignored) { }
            }
        }
    }
}
