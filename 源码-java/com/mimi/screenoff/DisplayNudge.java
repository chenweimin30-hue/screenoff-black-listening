package com.mimi.screenoff;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Method;

/** v29：反射直调 setBrightness（同拖亮度条的持久链路），再用电源键两下(26×2)走系统睡眠/唤醒兜底。 */
public final class DisplayNudge {
    private static Float saved;
    private static String savedInfo = "?";

    private DisplayNudge() {}

    private static Object obtainProxy() throws Throwable {
        Object binder = Class.forName("android.os.ServiceManager")
                .getMethod("getService", String.class).invoke(null, "display");
        if (binder == null) return null;
        return Class.forName("android.hardware.display.IDisplayManager$Stub")
                .getMethod("asInterface", Class.forName("android.os.IBinder")).invoke(null, binder);
    }

    private static String sh(String cmd) {
        try {
            Process p = new ProcessBuilder(new String[]{"/system/bin/sh", "-c", cmd})
                    .redirectErrorStream(true).start();
            InputStream is = p.getInputStream();
            BufferedReader br = new BufferedReader(new InputStreamReader(is));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                if (sb.length() > 0) sb.append('|');
                sb.append(line.trim());
            }
            br.close();
            p.waitFor();
            return sb.toString();
        } catch (Throwable e) {
            return "err";
        }
    }

    private static String dump() {
        return sh("echo ===SET===; settings get system screen_brightness; settings get system screen_brightness_mode;"
            + " echo ===PWR===; dumpsys power 2>/dev/null | grep -iE 'wake|screenOn|state|interactive' | head -8;"
            + " echo ===DPC===; dumpsys display 2>/dev/null | grep -iE 'Brightness|Reason|Auto|mScreen' | head -15");
    }

    private static String trunc(String s) {
        if (s == null) return "?";
        return s.length() <= 600 ? s : s.substring(0, 600) + "…";
    }

    public static void remember() {
        try {
            Object proxy = obtainProxy();
            if (proxy != null) {
                Method getB = proxy.getClass().getMethod("getBrightness", int.class);
                Object r = getB.invoke(proxy, Integer.valueOf(0));
                if (r instanceof Number) saved = Float.valueOf(((Number) r).floatValue());
            }
        } catch (Throwable e) {}
        try { savedInfo = dump(); } catch (Throwable e) {}
    }

    public static String nudge() {
        try {
            Object proxy = obtainProxy();
            if (proxy == null) return "亮度重算: 找不到 display 服务";
            Method getB = proxy.getClass().getMethod("getBrightness", int.class);
            Method setT = proxy.getClass().getMethod("setTemporaryBrightness", int.class, float.class);
            Method setP = proxy.getClass().getMethod("setBrightness", int.class, float.class);
            Object r = getB.invoke(proxy, Integer.valueOf(0));
            float cur = (r instanceof Number) ? ((Number) r).floatValue() : 0.5f;
            float base = saved != null ? saved.floatValue() : cur;
            boolean lowScale = base <= 1.5f;
            float step = lowScale ? 0.03f : 20f;
            boolean nearMax = lowScale ? base > 0.97f : base > 4000f;
            float target;
            if (nearMax) {
                target = base - step;
                if (lowScale) target = Math.max(target, 0.02f);
            } else {
                target = base + step;
                if (lowScale) target = Math.min(target, 1f);
            }
            setT.invoke(proxy, Integer.valueOf(0), Float.valueOf(target));
            Thread.sleep(120L);
            setT.invoke(proxy, Integer.valueOf(0), Float.valueOf(base));
            Thread.sleep(160L);
            // 持久亮度（拖亮度条同一条 binder 链路）
            String pers;
            try {
                setP.invoke(proxy, Integer.valueOf(0), Float.valueOf(base));
                pers = "setBrightness=ok";
            } catch (Throwable e) {
                pers = "setBrightness失败:" + e;
            }
            Thread.sleep(200L);
            setT.invoke(proxy, Integer.valueOf(0), Float.valueOf(Float.NaN));
            Thread.sleep(180L);
            // 兜底：模拟电源键两下（26 睡眠 → 26 唤醒），走系统正规睡眠/唤醒路径
            String pw = sh("input keyevent 26; sleep 300; input keyevent 26; echo pwExit=$?");
            Thread.sleep(400L);
            Object r2 = getB.invoke(proxy, Integer.valueOf(0));
            String after = dump();
            return "亮度重算 cur=" + cur + " saved=" + saved + " 完后=" + r2 + " " + pers + " 按键=" + pw
                    + " 前[" + trunc(savedInfo) + "] 后[" + trunc(after) + "]";
        } catch (Throwable e) {
            return "亮度重算失败: " + e;
        }
    }
}
