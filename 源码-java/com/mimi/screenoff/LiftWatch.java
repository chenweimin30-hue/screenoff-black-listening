package com.mimi.screenoff;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.SystemClock;

/** 抬手亮屏：黑屏期间监听加速度计，检测到“拿起手机并拿到眼前看”的动作后恢复屏幕。
 *  系统自带抬手亮屏只在系统息屏/Doze 时生效（本 App 是面板断电、系统仍认为亮屏），
 *  所以只能自己用传感器做。v31：姿态判定用绝对值消除 y 轴正负号歧义，首帧采样打日志。 */
public final class LiftWatch {
    private static volatile boolean on;
    private static volatile boolean fired;
    private static volatile boolean proxNear;
    private static Context app;
    private static SensorManager sm;
    private static SensorEventListener accL;
    private static SensorEventListener proxL;
    private static boolean inited;
    private static boolean loggedFirst;
    private static final float[] g = new float[3];
    private static long motionTime;
    private static boolean hadMotion;
    private static boolean preNotReading;
    private static int readCount;
    private static long lastFire;

    private LiftWatch() {}

    private static boolean reading(float x, float y, float z) {
        float n = (float) Math.sqrt(x * x + y * y + z * z);
        if (n <= 0.1f) return false;
        float ny = Math.abs(y / n);
        float nz = Math.abs(z / n);
        return ny > 0.45f && ny < 0.95f && nz > 0.20f && nz < 0.85f;
    }

    public static void start(Context c) {
        stop();
        try {
            final Context ctx = c.getApplicationContext();
            if (ctx == null) return;
            app = ctx;
            sm = (SensorManager) ctx.getSystemService(Context.SENSOR_SERVICE);
            if (sm == null) { ScreenController.appLog("抬手亮屏不可用：没有传感器服务"); return; }
            Sensor acc = sm.getDefaultSensor(Sensor.TYPE_ACCELEROMETER);
            if (acc == null) { ScreenController.appLog("抬手亮屏不可用：没有加速度计"); return; }
            Sensor prox = sm.getDefaultSensor(Sensor.TYPE_PROXIMITY);
            final float proxMax = prox != null ? prox.getMaximumRange() : 0f;
            ScreenController.appLog("抬手亮屏监听已启动(加速度计=有,距离=" + (prox != null ? "有,max=" + proxMax : "无") + ")");
            if (prox != null) {
                proxL = new SensorEventListener() {
                    public void onSensorChanged(SensorEvent e) {
                        try {
                            float v = e.values[0];
                            proxNear = proxMax > 0f && v < proxMax * 0.5f;
                        } catch (Throwable ignore) {}
                    }
                    public void onAccuracyChanged(Sensor s, int a) {}
                };
                sm.registerListener(proxL, prox, SensorManager.SENSOR_DELAY_NORMAL);
            }
            inited = false; loggedFirst = false; fired = false; hadMotion = false; readCount = 0;
            accL = new SensorEventListener() {
                public void onSensorChanged(SensorEvent e) {
                    try { onSample(e.values[0], e.values[1], e.values[2]); } catch (Throwable ignore) {}
                }
                public void onAccuracyChanged(Sensor s, int a) {}
            };
            sm.registerListener(accL, acc, SensorManager.SENSOR_DELAY_UI);
            on = true;
        } catch (Throwable t) {
            ScreenController.appLog("抬手亮屏监听启动失败:" + t);
        }
    }

    private static void onSample(float x, float y, float z) {
        if (!on || fired) return;
        long now = SystemClock.elapsedRealtime();
        if (!inited) {
            g[0] = x; g[1] = y; g[2] = z; inited = true;
        }
        if (!loggedFirst) {
            loggedFirst = true;
            ScreenController.appLog("加速度计首帧: x=" + (int)(x * 100) / 100f
                    + " y=" + (int)(y * 100) / 100f + " z=" + (int)(z * 100) / 100f);
        }
        float ox = g[0], oy = g[1], oz = g[2];
        float lx = x - ox, ly = y - oy, lz = z - oz;
        float lin = (float) Math.sqrt(lx * lx + ly * ly + lz * lz);
        boolean oldReading = reading(ox, oy, oz);
        g[0] = ox + 0.18f * (x - ox);
        g[1] = oy + 0.18f * (y - oy);
        g[2] = oz + 0.18f * (z - oz);
        boolean nowReading = reading(g[0], g[1], g[2]);
        if (lin > 0.18f) {
            motionTime = now;
            hadMotion = true;
            preNotReading = !oldReading;
            readCount = 0;
            return;
        }
        if (hadMotion) {
            if (now - motionTime > 1300L) {
                hadMotion = false;
                readCount = 0;
            } else if (nowReading) {
                readCount++;
                if (readCount >= 2 && preNotReading && !proxNear && now - lastFire > 2500L) {
                    fire(now);
                }
            } else {
                readCount = 0;
            }
        }
    }

    private static void fire(long now) {
        fired = true;
        on = false;
        lastFire = now;
        ScreenController.appLog("检测到抬手，按抬手处理：恢复屏幕");
        try { if (sm != null) { sm.unregisterListener(accL); sm.unregisterListener(proxL); } } catch (Throwable ignore) {}
        ScreenController.setScreen(app, true);
    }

    public static void stop() {
        on = false;
        try { if (sm != null) { sm.unregisterListener(accL); sm.unregisterListener(proxL); } } catch (Throwable ignore) {}
    }
}
