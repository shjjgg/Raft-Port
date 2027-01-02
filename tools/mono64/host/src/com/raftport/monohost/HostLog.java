package com.raftport.monohost;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Java-side crash-safe file logger.
 *
 * The native logger writes the same file independently. This class must not
 * depend on Mono, JNI return values, or successful Activity rendering.
 */
final class HostLog {
    static final String LOG_NAME = "mono_host.log";
    static final String PREV_LOG_NAME = "mono_host.prev.log";
    static final String STDIO_NAME = "mono_stdio.log";
    static final String STDIO_PREV_NAME = "mono_stdio.prev.log";
    static final String DOWNLOAD_NAME = "RaftMono64Host.log";
    static final String DOWNLOAD_CRASH_NAME = "RaftMono64Host-crash.log";

    private static final String TAG = "RaftMono64Host";
    private static final Object LOCK = new Object();
    private static Context appContext;
    private static File internalLog;
    private static File externalLog;
    private static File stdioLog;
    private static Thread.UncaughtExceptionHandler previousHandler;

    private HostLog() {
    }

    static void init(Context context) {
        appContext = context.getApplicationContext();

        File internalDir = appContext.getFilesDir();
        internalLog = new File(internalDir, LOG_NAME);
        stdioLog = new File(internalDir, STDIO_NAME);
        rotate(internalLog, PREV_LOG_NAME);
        rotate(stdioLog, STDIO_PREV_NAME);

        File externalDir = appContext.getExternalFilesDir(null);
        if (externalDir != null) {
            if (!externalDir.exists()) externalDir.mkdirs();
            externalLog = new File(externalDir, LOG_NAME);
            rotate(externalLog, PREV_LOG_NAME);
        }

        mergePreviousStdio();
        installUncaughtHandler();
        i("JAVA_LOG_INIT internal=" + internalLog.getAbsolutePath()
                + " external=" + (externalLog != null ? externalLog.getAbsolutePath() : "unavailable")
                + " stdio=" + stdioLog.getAbsolutePath());

        exportPreviousCrashIfPresent();
    }

    static File getInternalLogFile() {
        return internalLog;
    }

    static File getExternalLogFile() {
        return externalLog;
    }

    static File getStdioLogFile() {
        return stdioLog;
    }

    static void i(String message) {
        write("I", message, null);
    }

    static void e(String message, Throwable throwable) {
        write("E", message, throwable);
    }

    static String readCurrentLog() {
        synchronized (LOCK) {
            return readFile(internalLog);
        }
    }

    static String exportCurrentToDownloads() {
        synchronized (LOCK) {
            return exportFileToDownloads(internalLog, DOWNLOAD_NAME);
        }
    }

    private static void write(String level, String message, Throwable throwable) {
        String stack = throwable == null ? null : stackTrace(throwable);
        String line = timestamp() + " " + level + " " + message + "\n"
                + (stack != null ? stack + "\n" : "");

        Log.println("E".equals(level) ? Log.ERROR : Log.INFO, TAG, line.trim());

        synchronized (LOCK) {
            append(internalLog, line);
            append(externalLog, line);
        }
    }

    private static void append(File file, String text) {
        if (file == null) return;
        FileOutputStream os = null;
        try {
            os = new FileOutputStream(file, true);
            os.write(text.getBytes("UTF-8"));
            os.flush();
            os.getFD().sync();
        } catch (Throwable ignored) {
            // Logging must never crash the host.
        } finally {
            if (os != null) {
                try { os.close(); } catch (Throwable ignored) { }
            }
        }
    }

    private static void rotate(File file, String prevName) {
        if (file == null || !file.exists()) return;
        File prev = new File(file.getParentFile(), prevName);
        try {
            if (prev.exists() && !prev.delete()) {
                append(file, "JAVA_LOG_ROTATE_DELETE_FAIL prev=" + prev.getAbsolutePath() + "\n");
            }
            if (!file.renameTo(prev)) {
                append(file, "JAVA_LOG_ROTATE_RENAME_FAIL prev=" + prev.getAbsolutePath() + "\n");
            }
        } catch (Throwable t) {
            Log.e(TAG, "rotate log failed", t);
        }
    }

    private static void installUncaughtHandler() {
        previousHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override
            public void uncaughtException(Thread thread, Throwable throwable) {
                try {
                    write("E", "JAVA_UNCAUGHT_EXCEPTION thread=" + thread.getName(), throwable);
                    File crashFile = new File(appContext.getFilesDir(),
                            "java-crash-" + System.currentTimeMillis() + ".log");
                    FileOutputStream os = new FileOutputStream(crashFile, false);
                    os.write((timestamp() + " JAVA_CRASH thread=" + thread.getName() + "\n"
                            + stackTrace(throwable)).getBytes("UTF-8"));
                    os.flush();
                    os.getFD().sync();
                    os.close();
                } catch (Throwable ignored) {
                    // Best effort only.
                }

                if (previousHandler != null) {
                    previousHandler.uncaughtException(thread, throwable);
                } else {
                    android.os.Process.killProcess(android.os.Process.myPid());
                }
            }
        });
    }

    private static void mergePreviousStdio() {
        try {
            File stdioPrev = new File(internalLog.getParentFile(), STDIO_PREV_NAME);
            String stdio = readTail(stdioPrev, 65536);
            if (stdio == null || stdio.trim().isEmpty()) return;
            String merged = "\n===== PREVIOUS_MONO_STDIO_BEGIN =====\n"
                    + stdio
                    + "\n===== PREVIOUS_MONO_STDIO_END =====\n";
            append(internalLog, merged);
            append(externalLog, merged);
        } catch (Throwable t) {
            Log.e(TAG, "merge previous stdio failed", t);
        }
    }

    private static void exportPreviousCrashIfPresent() {
        try {
            File prev = new File(internalLog.getParentFile(), PREV_LOG_NAME);
            String text = readFile(prev);
            if (text == null) return;
            if (text.contains("NATIVE_CRASH_BEGIN") || text.contains("JAVA_UNCAUGHT_EXCEPTION")) {
                File stdioPrev = new File(internalLog.getParentFile(), STDIO_PREV_NAME);
                String stdio = readTail(stdioPrev, 65536);
                String bundle = text + "\n\n===== MONO_STDIO_BEGIN =====\n"
                        + (stdio != null ? stdio : "(no stdio log)")
                        + "\n===== MONO_STDIO_END =====\n";
                String result = exportTextToDownloads(bundle, DOWNLOAD_CRASH_NAME);
                i("PREVIOUS_CRASH_EXPORT " + result);
            }
        } catch (Throwable t) {
            e("PREVIOUS_CRASH_EXPORT_FAIL", t);
        }
    }

    private static String exportFileToDownloads(File file, String displayName) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            return "DOWNLOAD_SKIP=requires Android 10+; external="
                    + (externalLog != null ? externalLog.getAbsolutePath() : "unavailable");
        }
        if (file == null || !file.exists()) return "DOWNLOAD_SKIP=no log file";

        Uri uri = null;
        try {
            ContentValues values = new ContentValues();
            values.put(MediaStore.Downloads.DISPLAY_NAME, displayName);
            values.put(MediaStore.Downloads.MIME_TYPE, "text/plain");
            values.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/");
            values.put(MediaStore.Downloads.IS_PENDING, 1);

            uri = appContext.getContentResolver().insert(
                    MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) return "DOWNLOAD_INSERT_NULL";

            try (InputStream in = new FileInputStream(file);
                 OutputStream out = appContext.getContentResolver().openOutputStream(uri)) {
                if (out == null) throw new IllegalStateException("openOutputStream null");
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                out.flush();
            }

            ContentValues done = new ContentValues();
            done.put(MediaStore.Downloads.IS_PENDING, 0);
            appContext.getContentResolver().update(uri, done, null, null);
            return "DOWNLOAD=Download/" + displayName + " uri=" + uri;
        } catch (Throwable t) {
            if (uri != null) {
                try {
                    appContext.getContentResolver().delete(uri, null, null);
                } catch (Throwable ignored) { }
            }
            return "DOWNLOAD_FAIL=" + t;
        }
    }

    private static String exportTextToDownloads(String text, String displayName) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            return "DOWNLOAD_SKIP=requires Android 10+";
        }
        Uri uri = null;
        try {
            ContentValues values = new ContentValues();
            values.put(MediaStore.Downloads.DISPLAY_NAME, displayName);
            values.put(MediaStore.Downloads.MIME_TYPE, "text/plain");
            values.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/");
            values.put(MediaStore.Downloads.IS_PENDING, 1);

            uri = appContext.getContentResolver().insert(
                    MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) return "DOWNLOAD_INSERT_NULL";

            byte[] data = text.getBytes("UTF-8");
            try (OutputStream out = appContext.getContentResolver().openOutputStream(uri)) {
                if (out == null) throw new IllegalStateException("openOutputStream null");
                out.write(data);
                out.flush();
            }

            ContentValues done = new ContentValues();
            done.put(MediaStore.Downloads.IS_PENDING, 0);
            appContext.getContentResolver().update(uri, done, null, null);
            return "DOWNLOAD=Download/" + displayName + " uri=" + uri;
        } catch (Throwable t) {
            if (uri != null) {
                try {
                    appContext.getContentResolver().delete(uri, null, null);
                } catch (Throwable ignored) { }
            }
            return "DOWNLOAD_FAIL=" + t;
        }
    }

    private static String readFile(File file) {
        if (file == null || !file.exists()) return null;
        try (FileInputStream in = new FileInputStream(file)) {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return "LOG_READ_FAIL=" + t;
        }
    }

    private static String readTail(File file, int maxBytes) {
        if (file == null || !file.exists()) return null;
        try (FileInputStream in = new FileInputStream(file)) {
            long remaining = file.length();
            long skip = Math.max(0, remaining - maxBytes);
            while (skip > 0) {
                long skipped = in.skip(skip);
                if (skipped <= 0) break;
                skip -= skipped;
            }
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return "STDIO_READ_FAIL=" + t;
        }
    }

    private static String stackTrace(Throwable t) {
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw);
        t.printStackTrace(pw);
        pw.flush();
        return sw.toString();
    }

    private static String timestamp() {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
    }
}
