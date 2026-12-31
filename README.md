# 黑屏听剧 App —— 完整代码与排查记录仓库（v31）

> 给后续接手的 AI / 开发者看的自包含仓库：App 功能、设计想法、v18→v31 每版改动与实测结果、日志数值、已试方法与失败原因、未决疑点、构建配方、全部源码与原始安装包都在这里。

## 1. 一句话概况
- 包名：`com.mimi.screenoff`
- 设备/系统：realme RMX2205（真我 Q3 Pro，天玑 1100，AMOLED），Android 13，ColorOS
- minSdk 26 / targetSdk 30；Shizuku（shell uid 2000）提权
- 当前版本：v31（versionCode 31 / versionName 1.30）
- 要做的事：听短剧时把面板真正断电、声音继续；需要时恢复亮屏。
- 核心未解决问题：**恢复亮屏后背光只剩满格约 1/4、偏暗**；抬手亮屏手势未命中；恢复兜底会误触发系统双击电源键、弹出快捷卡包。

## 2. 源码形态说明（重要）
- 原始 v18 没有留存 Java 工程源码，现有主体是从 APK 反编译得到的 **smali 字节码**（`源码-dec/smali/`）。
- 本项目后续新增/改动的业务类只有 `DisplayNudge`、`VolWatch`、`LiftWatch` 三个 Java 类；`ScreenController.java` 是编译桩。它们编译转 smali 后已落在 `源码-dec/smali/com/mimi/screenoff/`。
- 其余类（MainActivity、SettingsActivity、ScreenService、HeadsetService 等）只有 smali，阅读时按 smali 指令对照。

## 3. App 侧关键类

| 类 | 职责 |
|----|------|
| `MainActivity` | 桌面入口，触发黑屏听剧；含桌面快捷方式 shortcuts |
| `SettingsActivity` | 设置与诊断页：授权 Shizuku、查看日志、按键/亮度诊断输出 |
| `ScreenService` | Shizuku 用户服务主体：面板开/关、evdev 按键监听、音量/双击恢复、调用 DisplayNudge |
| `ScreenController` | 日志/屏幕控制桩（原始 v18 内部分发） |
| `HeadsetService` | 蓝牙耳机按键控制（播放/暂停/继续）；挂载 VolWatch、LiftWatch 监听 |
| `DisplayNudge` | **亮度问题核心**：黑屏前记录亮度；恢复时反射 IDisplayManager 拨临时/持久亮度，兜底模拟电源键 |
| `VolWatch` | 音量变化后备轮询（防音量键事件没送到 getevent） |
| `LiftWatch` | 加速度计抬手亮屏（App 自实现，系统手势在本场景不触发） |
| `IUserService` (+ Stub/Proxy/Default) | Shizuku 用户服务 AIDL 接口 |
| `CrashApp` / `CrashActivity` | 崩溃捕获进程 |

`rikka/shizuku/`、`moe/shizuku/` 目录是 Shizuku 框架自身代码，非业务代码。

## 4. 给接手 AI 的快速结论
1. **事件链路没问题**：v20 日志已证明音量键事件与恢复调用都能到达；偏暗不是触发丢事件。
2. **面板通电了但底层背光没被拉满**：临时亮度拨弄（v21–v24）、SF 直写（v25 返回 false）、WAKEUP 224（v26 无效）、`cmd display set-brightness`（v28 exit 0 未写进）、反射 setBrightness（v29/v31）都没把 Apollo 背光真正拉起；手动拖亮度条却能亮，差别在写入通道/权限。
3. **根因理论**（社区 ColorOS 16 实测）：`setDisplayPowerMode(OFF)` 后 ApolloService 把 lcd-backlight 写 0；NORMAL 后面板通电但背光留 0，等环境光变化约 17 秒才恢复。本机为 ColorOS 13，workaround 只做到能亮但偏暗。
4. **快捷卡包弹窗**：兜底 `26; sleep 300; 26` 被 realme 识别成双击电源键，唤起钱包快捷卡包；拉大间隔或改用 SLEEP/WAKEUP 专用键码可规避。
5. **抬手未命中**：加速度计有数据（首帧 x=-7.4 y=5.73 z=-2.37），但姿态/动作判定没触发；需逐帧日志调参。

## 5. 关键事实速查
- 本机亮度刻度：0..2047，2047=满格；`getBrightness()` 返回 2047 量级。
- 恢复后典型 DPC 亮度值：862/782（自动模式）、2047（手动模式设置值）、1776、966、1205、174、875、1275、1022、284、4.0 等（详见交接文档第四节）。
- 真实背光 sysfs 节点全程读不到（NODE 段为空）；shell uid 2000 权限/通道差别未定性。
- 受限环境：无 adb、无 logcat、无实时 dumpsys；诊断只能靠 App 内 shell 输出写日志。

## 6. 复现打包
完整命令见 `文档/交接文档.md` 第 8.4 节；工具版本见第 8.5 节；签名信息见第 8.2 节。
- 签名库 `mimi2.jks` 未随仓库分发（口令已隐藏，别名 mimi）；覆盖安装必须同签名，否则要重新授权 Shizuku。
- 每版递增 `源码-dec/apktool.yml` 的 `versionCode`/`versionName`。

## 7. 未决与备选方向
详见 `文档/交接文档.md` 第七节（未决疑点）与第十节（备选思路）。最值得先试的两条：
- 面板保持点亮、只把背光压到 0 级（避开 Apollo 状态卡死）；
- 补真机 logcat 与背光节点枚举（需要能连 adb 的电脑）。

## 8. 本仓库不含的二进制文件
- 各版本 APK（v18 原件、v20–v31 签名包）、桌面图标 PNG 为二进制，未纳入 Git；APK 下载短链见 `文档/交接文档.md` 第九节。
- 签名库 `mimi2.jks` 未纳入；口令已隐藏。
- AOSP 源码副本（DPC/DMS/SurfaceControl）与社区 issue #6570 原件未纳入，对应 AOSP 路径见交接文档 8.7 节。
- `源码-dec/smali/rikka/`、`源码-dec/smali/moe/` 为 Shizuku 框架自带代码，非业务代码。
