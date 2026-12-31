package com.mimi.screenoff;

import android.content.Context;
import android.media.AudioManager;

/** 后备方案：黑屏监听期间轮询媒体音量，一旦变化就恢复屏幕（防止音量键事件没送到 getevent） */
public final class VolWatch {
    private static volatile boolean on;
    private static volatile int base;
    private static Context app;

    private VolWatch() {}

    public static void start(Context c) {
        stop();
        try {
            final Context ctx = c.getApplicationContext();
            if (ctx == null) return;
            app = ctx;
            AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
            if (am == null) return;
            base = am.getStreamVolume(AudioManager.STREAM_MUSIC);
            on = true;
            Thread th = new Thread(new Runnable() {
                public void run() {
                    try {
                        AudioManager am = (AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
                        if (am == null) return;
                        while (on) {
                            try { Thread.sleep(200L); } catch (Throwable e) { return; }
                            if (!on) return;
                            int v = am.getStreamVolume(AudioManager.STREAM_MUSIC);
                            if (v != base) {
                                on = false;
                                ScreenController.appLog("检测到音量变化(" + base + "→" + v + ")，按音量键处理：恢复屏幕");
                                ScreenController.setScreen(app, true);
                                return;
                            }
                        }
                    } catch (Throwable ignore) {}
                }
            }, "volwatch");
            th.setDaemon(true);
            th.start();
            ScreenController.appLog("音量变化后备监听已启动(基准=" + base + ")");
        } catch (Throwable ignore) {}
    }

    public static void stop() {
        on = false;
    }
}
