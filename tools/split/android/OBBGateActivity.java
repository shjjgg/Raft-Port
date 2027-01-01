package com.raft.port;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ContentResolver;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.provider.OpenableColumns;
import android.text.method.ScrollingMovementMethod;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/**
 * Pre-Unity OBB gate:
 * - Runs BEFORE Unity native engine starts (plain Android Activity, no Unity dependency).
 * - Verifies OBB SHA-256 against assets/obb_meta.txt (sealed inside the APK's v2/v3 signature).
 * - Uses a verified-marker cache so subsequent launches skip re-hashing 1.3 GB.
 * - When missing or mismatched, opens ACTION_OPEN_DOCUMENT so user can pick .obb anywhere on device.
 * - Copies into Context.getObbDir() (app-private OBB folder: writable by app on all Android versions).
 */
public class OBBGateActivity extends Activity {
    private static final int REQ_PICK_OBB = 4101;
    private static final int BG_BLUE = Color.rgb(13, 65, 86);
    private static final int FG_CREAM = Color.rgb(243, 230, 200);

    private String obbName = "";
    private String expectedSha = "";
    private long expectedBytes = -1L;

    private File obbDir;
    private File obbFile;
    private File markerFile;

    private TextView statusView;
    private TextView detailView;
    private TextView hashView;
    private Button pickButton;
    private ProgressBar progressBar;

    private volatile boolean checking = false;
    private volatile boolean launchedUnity = false;
    private boolean autoPickerOpened = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);

        // Assembled single full APK keeps assets/bin/Data inside the APK (no external OBB needed).
        // Detect embedded Unity data and jump straight to UnityPlayerActivity.
        if (hasEmbeddedUnityData()) {
            finishAndLaunch();
            return;
        }

        obbDir = getObbDir();
        if (obbDir == null) {
            obbDir = new File(getFilesDir(), "obb_fallback");
        }
        markerFile = new File(getFilesDir(), "obb_verified.meta");
        obbFile = new File(obbDir, "pending.obb");

        buildUi();
        boolean metaOk = loadMeta();
        if (!metaOk) {
            statusView.setText("安装包元数据损坏（obb_meta.txt 缺失或格式错误），请重新安装正版签名 APK。");
            statusView.setTextColor(Color.rgb(255, 120, 110));
            pickButton.setEnabled(false);
            return;
        }
        obbFile = new File(obbDir, obbName);
        detailView.setText("期望文件：" + obbName + "\n期望大小：" + formatSize(expectedBytes)
                + " (" + expectedBytes + " 字节)\n目标位置：" + obbFile.getAbsolutePath());

        setPickEnabled(true);
        startInitialCheck();
    }

    private boolean hasEmbeddedUnityData() {
        try {
            InputStream in = getAssets().open("bin/Data/globalgamemanagers");
            if (in != null) {
                try { in.close(); } catch (Throwable ignored) { }
                return true;
            }
        } catch (Throwable ignored) { }
        try {
            String[] entries = getAssets().list("bin/Data");
            return entries != null && entries.length > 0;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER_VERTICAL | Gravity.CENTER_HORIZONTAL);
        int pad = dp(32);
        root.setPadding(pad, dp(16), pad, dp(16));
        root.setBackgroundColor(BG_BLUE);

        TextView title = new TextView(this);
        title.setText("RAFT  离线资源包校验");
        title.setTextColor(FG_CREAM);
        title.setTextSize(26f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setGravity(Gravity.CENTER);
        root.addView(title);

        statusView = new TextView(this);
        statusView.setText("正在检查本地资源包…");
        statusView.setTextColor(Color.WHITE);
        statusView.setTextSize(18f);
        statusView.setGravity(Gravity.CENTER);
        statusView.setPadding(0, dp(16), 0, dp(8));
        root.addView(statusView);

        progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progressBar.setMax(1000);
        progressBar.setProgress(0);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(10));
        plp.setMargins(pad, 0, pad, dp(8));
        root.addView(progressBar, plp);

        pickButton = new Button(this);
        pickButton.setText("选择 OBB 资源文件（.obb）");
        pickButton.setTextSize(20f);
        pickButton.setTextColor(Color.WHITE);
        pickButton.setBackgroundColor(Color.rgb(32, 102, 124));
        pickButton.setPadding(dp(28), dp(12), dp(28), dp(12));
        pickButton.setOnClickListener(v -> openPicker());
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.setMargins(0, dp(8), 0, dp(8));
        root.addView(pickButton, blp);

        detailView = new TextView(this);
        detailView.setTextColor(Color.rgb(190, 215, 224));
        detailView.setTextSize(13f);
        detailView.setGravity(Gravity.CENTER);
        root.addView(detailView);

        hashView = new TextView(this);
        hashView.setTextColor(Color.rgb(160, 190, 205));
        hashView.setTextSize(11f);
        hashView.setGravity(Gravity.CENTER);
        hashView.setMovementMethod(new ScrollingMovementMethod());
        hashView.setMaxLines(4);
        hashView.setPadding(0, dp(8), 0, 0);
        root.addView(hashView);

        setContentView(root);
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    private boolean loadMeta() {
        try {
            InputStream in = getAssets().open("obb_meta.txt");
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) != -1) bos.write(buf, 0, n);
            in.close();
            String[] lines = new String(bos.toByteArray(), StandardCharsets.UTF_8).trim().split("\\r?\\n");
            if (lines.length < 3) return false;
            obbName = lines[0].trim();
            expectedSha = lines[1].trim().toLowerCase();
            expectedBytes = Long.parseLong(lines[2].trim());
            if (expectedSha.length() != 64 || obbName.isEmpty()) return false;
            hashView.setText("绑定签名 SHA-256（写入已签名 APK）：\n" + expectedSha);
            return true;
        } catch (Exception e) {
            hashView.setText("读取 obb_meta.txt 异常: " + e);
            return false;
        }
    }

    private void startInitialCheck() {
        if (checking) return;
        checking = true;
        final File markerSnapshot = markerFile;
        new Thread(() -> {
            try {
                String markerKey = expectedSha + ":" + expectedBytes;
                if (obbFile.isFile() && obbFile.length() == expectedBytes
                        && markerSnapshot.isFile() && readSmall(markerSnapshot).trim().equals(markerKey)) {
                    postStatus("本地资源包已验证，正在启动游戏…", FG_CREAM);
                    updateProgress(1000);
                    finishAndLaunch();
                    return;
                }
                if (obbFile.isFile() && obbFile.length() == expectedBytes) {
                    postStatus("正在校验已存在的资源包完整性（仅此一次）…", Color.WHITE);
                    String actual = sha256File(obbFile);
                    if (expectedSha.equals(actual)) {
                        writeMarker(markerKey);
                        postStatus("校验通过，正在启动游戏…", FG_CREAM);
                        updateProgress(1000);
                        finishAndLaunch();
                        return;
                    }
                }
                // Also check external files dir fallback where user may have placed OBB manually
                File extDir = getExternalFilesDir(null);
                final File extCandidate = extDir != null ? new File(extDir, obbName) : null;
                if (extCandidate != null && extCandidate.isFile() && extCandidate.length() == expectedBytes) {
                    postStatus("在扩展目录发现候选 OBB，正在校验并迁入标准 OBB 目录…", Color.WHITE);
                    String actual = sha256File(extCandidate);
                    if (expectedSha.equals(actual)) {
                        copyFile(extCandidate, obbFile);
                        writeMarker(markerKey);
                        finishAndLaunch();
                        return;
                    }
                }
                postStatus("未检测到有效资源包（或大小/哈希不符）。\n请在弹出的系统窗口中选择你下载的 " + obbName, FG_CREAM);
                updateProgress(0);
            } catch (Throwable t) {
                postStatus("检查资源异常: " + t.getMessage() + "\n请点击下方按钮手动选择 OBB 文件。", Color.rgb(255, 150, 140));
            } finally {
                checking = false;
                runOnUiThread(() -> {
                    setPickEnabled(true);
                    if (!launchedUnity && !autoPickerOpened) {
                        autoPickerOpened = true;
                        openPicker();
                    }
                });
            }
        }, "OBB-InitialCheck").start();
    }

    private void openPicker() {
        if (checking) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        try {
            startActivityForResult(intent, REQ_PICK_OBB);
        } catch (ActivityNotFoundException e) {
            try {
                startActivityForResult(new Intent(Intent.ACTION_GET_CONTENT).setType("*/*").addCategory(Intent.CATEGORY_OPENABLE), REQ_PICK_OBB);
            } catch (Throwable t) {
                Toast.makeText(this, "未找到系统文件选择器，请使用系统文件管理器手动放置 OBB。", Toast.LENGTH_LONG).show();
            }
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQ_PICK_OBB) return;
        if (resultCode == RESULT_OK && data != null && data.getData() != null) {
            Uri uri = data.getData();
            try {
                getContentResolver().takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Throwable ignored) { }
            startImportUri(uri);
        } else if (!launchedUnity) {
            postStatus("尚未选择资源包。点下方按钮选择 " + obbName + " 即可继续。", FG_CREAM);
        }
    }

    private void startImportUri(final Uri uri) {
        if (checking) return;
        checking = true;
        setPickEnabled(false);
        progressBar.setProgress(0);
        new Thread(() -> {
            File tmp = new File(obbDir, obbName + ".tmp");
            try {
                if (obbDir != null && !obbDir.exists()) obbDir.mkdirs();
                long total = querySize(uri);
                String pickedName = queryName(uri);
                postStatus("已选择：" + (pickedName != null ? pickedName : uri.toString())
                        + "\n正在复制并进行 SHA-256 严格校验（请勿退出）…", Color.WHITE);

                MessageDigest md = MessageDigest.getInstance("SHA-256");
                long written = 0L;
                byte[] buf = new byte[1024 * 1024];
                ContentResolver cr = getContentResolver();
                InputStream in = cr.openInputStream(uri);
                if (in == null) throw new IOException("无法打开所选文件的输入流");
                FileOutputStream fos = new FileOutputStream(tmp);
                try {
                    int r;
                    long lastReport = 0L;
                    while ((r = in.read(buf)) != -1) {
                        fos.write(buf, 0, r);
                        md.update(buf, 0, r);
                        written += r;
                        if (written - lastReport > 64L * 1024L * 1024L || (total > 0 && written >= total)) {
                            lastReport = written;
                            if (total > 0) {
                                final int perm = (int) Math.min(999L, (written * 1000L) / total);
                                updateProgress(perm);
                            }
                            final long wCopy = written;
                            runOnUiThread(() -> progressBar.setContentDescription(String.valueOf(wCopy)));
                        }
                    }
                    fos.flush();
                    fos.getFD().sync();
                } finally {
                    try { fos.close(); } catch (Throwable ignored) { }
                    try { in.close(); } catch (Throwable ignored) { }
                }

                StringBuilder sb = new StringBuilder();
                for (byte b : md.digest()) sb.append(String.format("%02x", b));
                String actualSha = sb.toString();

                if (!expectedSha.equals(actualSha)) {
                    tmp.delete();
                    postStatus("严格签名校验失败：SHA-256 不匹配！\n文件可能选错、下载不完整或被修改，已删除临时副本。\n请重新下载官方 OBB 并选择正确文件。",
                            Color.rgb(255, 110, 100));
                    updateProgress(0);
                    runOnUiThread(() -> hashView.setText("期望 SHA-256: " + expectedSha + "\n实际 SHA-256: " + actualSha));
                    return;
                }

                postStatus("SHA-256 校验通过，正在启用资源包…", FG_CREAM);
                updateProgress(1000);
                File dst = new File(obbDir, obbName);
                if (dst.exists() && !dst.delete()) {
                    throw new IOException("无法替换旧 OBB 文件: " + dst);
                }
                if (!tmp.renameTo(dst)) {
                    // Fallback copy across mount points if rename fails
                    copyFile(tmp, dst);
                    tmp.delete();
                }
                writeMarker(expectedSha + ":" + expectedBytes);
                postStatus("资源包就绪，正在启动 Raft…", FG_CREAM);
                finishAndLaunch();
            } catch (Throwable t) {
                try { if (tmp.exists()) tmp.delete(); } catch (Throwable ignored) { }
                postStatus("导入 OBB 失败：" + t.getMessage() + "\n请检查剩余存储空间后重试。", Color.rgb(255, 120, 110));
                updateProgress(0);
            } finally {
                checking = false;
                runOnUiThread(() -> setPickEnabled(true));
            }
        }, "OBB-Import").start();
    }

    private void finishAndLaunch() {
        if (launchedUnity) return;
        launchedUnity = true;
        runOnUiThread(() -> {
            try {
                Intent intent = new Intent();
                intent.setClassName(getPackageName(), "com.unity3d.player.UnityPlayerActivity");
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                startActivity(intent);
                finish();
            } catch (Throwable t) {
                launchedUnity = false;
                if (statusView != null) {
                    statusView.setText("启动游戏主界面失败: " + t.getMessage());
                    statusView.setTextColor(Color.rgb(255, 120, 110));
                }
            }
        });
    }

    private String queryName(Uri uri) {
        Cursor c = null;
        try {
            c = getContentResolver().query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (c != null && c.moveToFirst()) return c.getString(0);
        } catch (Throwable ignored) {
        } finally {
            if (c != null) c.close();
        }
        return uri.getLastPathSegment();
    }

    private long querySize(Uri uri) {
        ParcelFileDescriptor pfd = null;
        try {
            pfd = getContentResolver().openFileDescriptor(uri, "r");
            return pfd != null ? pfd.getStatSize() : -1L;
        } catch (Throwable t) {
            return -1L;
        } finally {
            try { if (pfd != null) pfd.close(); } catch (Throwable ignored) { }
        }
    }

    private String sha256File(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        FileInputStream in = new FileInputStream(f);
        byte[] buf = new byte[1024 * 1024];
        try {
            int r;
            while ((r = in.read(buf)) != -1) md.update(buf, 0, r);
        } finally {
            in.close();
        }
        StringBuilder sb = new StringBuilder();
        for (byte b : md.digest()) sb.append(String.format("%02x", b));
        return sb.toString();
    }

    private void copyFile(File src, File dst) throws IOException {
        FileInputStream in = new FileInputStream(src);
        FileOutputStream out = new FileOutputStream(dst);
        byte[] buf = new byte[1024 * 1024];
        try {
            int r;
            while ((r = in.read(buf)) != -1) out.write(buf, 0, r);
            out.flush();
            out.getFD().sync();
        } finally {
            try { in.close(); } catch (Throwable ignored) { }
            try { out.close(); } catch (Throwable ignored) { }
        }
    }

    private String readSmall(File f) throws IOException {
        FileInputStream in = new FileInputStream(f);
        byte[] b = new byte[256];
        int n = in.read(b);
        in.close();
        return n > 0 ? new String(b, 0, n, StandardCharsets.UTF_8) : "";
    }

    private void writeMarker(String key) {
        try {
            FileOutputStream out = new FileOutputStream(markerFile);
            out.write(key.getBytes(StandardCharsets.UTF_8));
            out.getFD().sync();
            out.close();
        } catch (Throwable ignored) { }
    }

    private String formatSize(long b) {
        if (b < 0) return "未知";
        return String.format(java.util.Locale.US, "%.1f MB", b / 1048576.0);
    }

    private void setPickEnabled(final boolean enabled) {
        runOnUiThread(() -> {
            if (pickButton != null) {
                pickButton.setEnabled(enabled);
                pickButton.setAlpha(enabled ? 1.0f : 0.55f);
            }
        });
    }

    private void postStatus(final String s, final int color) {
        runOnUiThread(() -> {
            if (statusView != null) {
                statusView.setText(s);
                statusView.setTextColor(color);
            }
        });
    }

    private void updateProgress(final int v) {
        runOnUiThread(() -> {
            if (progressBar != null) progressBar.setProgress(v);
        });
    }
}
