#!/usr/bin/env bash
# ============================================================
# SillyBar 方案A（联网下载运行时版）可复现构建脚本
#
# 从仓库原有原版 APK 分片出发，重新构建出：
#   - 移除内置 assets/runtime.zip
#   - 注入 RuntimeFetcher 下载器（ghproxy 优先 → raw 回退）
#   - 首次启动联网下载 49 分片 runtime（约49MB）
#   - APK 体积约 50MB
#
# 用法（本地或 CI）:
#   bash build.sh
# 产物: out/SillyTavern-v1.6-online.apk
# ============================================================
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
WORK="$ROOT/.work"
OUT="$ROOT/out"
REPO_RAW="https://raw.githubusercontent.com/onoomo/sillybar/main"

echo "=== [0/8] 环境检查 ==="
java -version 2>&1 | head -1
python3 --version
command -v curl >/dev/null && echo "curl ok"
command -v javac >/dev/null && echo "javac ok"

mkdir -p "$WORK" "$OUT"

# ---- 工具准备（带缓存）----
TOOLS="$ROOT/.tools"
mkdir -p "$TOOLS"
if [ ! -f "$TOOLS/apktool.jar" ]; then
  echo "=== 下载 apktool 2.9.3 ==="
  curl -fsSL --retry 5 -o "$TOOLS/apktool.jar" \
    "https://github.com/iBotPeaches/Apktool/releases/download/v2.9.3/apktool_2.9.3.jar"
fi
if [ ! -f "$TOOLS/r8.jar" ]; then
  echo "=== 下载 R8 (含 d8) ==="
  # R8 只在 Google Maven 仓库，不在 Maven Central（repo1.maven.org 会 404）
  curl -fsSL --retry 5 -o "$TOOLS/r8.jar" \
    "https://dl.google.com/dl/android/maven2/com/android/tools/r8/8.3.37/r8-8.3.37.jar"
fi
if [ ! -f "$TOOLS/za/zipalign" ]; then
  echo "=== 下载 zipalign (build-tools 33.0.2) ==="
  curl -fsSL --retry 5 -o "$TOOLS/bt.zip" \
    "https://dl.google.com/android/repository/build-tools_r33.0.2-linux.zip"
  unzip -o -q "$TOOLS/bt.zip" -d "$TOOLS/bt"
  mkdir -p "$TOOLS/za/lib64"
  cp "$TOOLS/bt/android-13/zipalign" "$TOOLS/za/zipalign"
  cp "$TOOLS/bt/android-13/lib64/libc++.so" "$TOOLS/bt/android-13/lib64/libc++.so.1" "$TOOLS/za/lib64/" 2>/dev/null || true
  chmod +x "$TOOLS/za/zipalign"
  rm -rf "$TOOLS/bt" "$TOOLS/bt.zip"
fi
if [ ! -f "$TOOLS/apksigner.jar" ]; then
  echo "=== 下载 apksigner (build-tools 33.0.2) ==="
  curl -fsSL --retry 5 -o "$TOOLS/bt2.zip" \
    "https://dl.google.com/android/repository/build-tools_r33.0.2-linux.zip"
  unzip -o -q "$TOOLS/bt2.zip" -d "$TOOLS/bt2"
  cp "$TOOLS/bt2/android-13/lib/apksigner.jar" "$TOOLS/apksigner.jar"
  cp "$TOOLS/bt2/android-13/apksigner" "$TOOLS/apksigner"
  chmod +x "$TOOLS/apksigner"
  rm -rf "$TOOLS/bt2" "$TOOLS/bt2.zip"
fi

# ---- 1. 获取原版 APK（3 大分片合并）----
if [ ! -f "$WORK/original.apk" ]; then
  echo "=== [1/8] 下载原版 APK 分片并合并 ==="
  for i in 0 1 2; do
    curl -fsSL --retry 8 --retry-delay 3 -o "$WORK/apk-part-$i" \
      "$REPO_RAW/packs/1.0.0/apk-part-$i"
  done
  cat "$WORK/apk-part-0" "$WORK/apk-part-1" "$WORK/apk-part-2" > "$WORK/original.apk"
fi
MD5=$(md5sum "$WORK/original.apk" | awk '{print $1}')
echo "原版 APK MD5: $MD5 (期望 b16971f6790ab710d06b5e29c5ccb1fd)"
if [ "$MD5" != "b16971f6790ab710d06b5e29c5ccb1fd" ]; then
  echo "ERROR: 原版 APK MD5 不符"; exit 1
fi

# ---- 2. 干净反编译 ----
echo "=== [2/8] apktool 反编译 ==="
rm -rf "$WORK/decompiled"
java -jar "$TOOLS/apktool.jar" d "$WORK/original.apk" -o "$WORK/decompiled" -f

# ---- 2.5 应用自定义透明 PNG 图标 ----
echo "=== [2.5/8] 应用透明 PNG 图标（去白底） ==="
if [ -d "$ROOT/icons/res" ]; then
  python3 "$ROOT/patches/apply_icon.py" "$WORK/decompiled" "$ROOT/icons/res"
else
  echo "  (未找到 icons/res，跳过图标替换，沿用原图标)"
fi

# ---- 2.6 应用显示名称 ----
echo "=== [2.6/8] 应用显示名称：心梦酒馆 ==="
python3 - "$WORK/decompiled/res/values/strings.xml" <<'PY'
import sys
p = sys.argv[1]
with open(p, encoding='utf-8') as f:
    s = f.read()
old = '<string name="app_name">SillyTavern</string>'
new = '<string name="app_name">心梦酒馆</string>'
if old in s:
    s = s.replace(old, new)
elif new not in s:
    s = s.replace('</resources>', '    ' + new + '\n</resources>')
with open(p, 'w', encoding='utf-8') as f:
    f.write(s)
print('  app_name = 心梦酒馆')
PY

# ---- 2.7 隐藏状态栏 + 适配挖孔屏 ----
echo "=== [2.7/8] 隐藏状态栏 + 挖孔屏适配 ==="
python3 "$ROOT/patches/patch_styles.py" "$WORK/decompiled/res/values/styles.xml" "$WORK/decompiled/res/values/colors.xml"

# ---- 3. 注入 smali 补丁 ----
echo "=== [3/8] 注入下载逻辑到 smali ==="
SMALI="$WORK/decompiled/smali_classes2/com/sillytavern/mobile/MainActivity.smali"
SMALI_WC="$WORK/decompiled/smali_classes2/com/sillytavern/mobile/MainActivity\$2.smali"
python3 "$ROOT/patches/patch_smali.py" "$SMALI" "$SMALI_WC"

# ---- 3.1 保活通知点击目标改为 HomeActivity（点通知=回首页，绝不自动进酒馆）----
echo "=== [3.1/8] 保活通知点击回首页 ==="
SMALI_KA="$WORK/decompiled/smali_classes2/com/sillytavern/mobile/KeepAliveService.smali"
python3 "$ROOT/patches/patch_keepalive.py" "$SMALI_KA"

# ---- 3.5 注入 NodeStopReceiver（manifest 已声明在 :node 进程，此前漏复制导致类缺失、
#      STOP_NODE 广播无人接收只能走兜底）----
echo "=== [3.5/8] 注入 NodeStopReceiver.smali 到 :node 进程 ==="
mkdir -p "$WORK/decompiled/smali_classes2/com/sillytavern/mobile"
cp -f "$ROOT/patches/smali/NodeStopReceiver.smali" \
  "$WORK/decompiled/smali_classes2/com/sillytavern/mobile/NodeStopReceiver.smali"
echo "  NodeStopReceiver.smali 已注入"

# ---- 4. 编译下载器 + 备份桥 Java → class → dex ----
echo "=== [4/8] 编译 RuntimeFetcher + CrashLogger + BackupBridge → classes3.dex ==="
rm -rf "$WORK/javac" "$WORK/d8out" "$WORK/javastub"
mkdir -p "$WORK/javac" "$WORK/d8out" "$WORK/javastub/android/webkit" "$WORK/javastub/android/os" "$WORK/javastub/android/widget" "$WORK/javastub/android/view" "$WORK/javastub/android/util" "$WORK/javastub/android/content" "$WORK/javastub/android/content/res" "$WORK/javastub/android/net" "$WORK/javastub/android/graphics" "$WORK/javastub/android/provider"
# @JavascriptInterface 必须是 RUNTIME retention，否则 WebView 反射不到桥方法。
# 用本地 stub 编译（含 @Retention(RUNTIME)），D8 时不打包 stub 本身，
# 运行时由系统提供真正的 android.webkit.JavascriptInterface。
cat > "$WORK/javastub/android/webkit/JavascriptInterface.java" <<'STUB'
package android.webkit;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface JavascriptInterface {}
STUB
# SplashProgress 只用到 Handler.postDelayed 和 TextView.setText/isShown，
# 用最小 stub 编译；D8 排除 stub，运行时用系统真类。
cat > "$WORK/javastub/android/os/Handler.java" <<'STUB'
package android.os;
public class Handler {
    public final boolean postDelayed(Runnable r, long delayMillis) { return true; }
}
STUB
cat > "$WORK/javastub/android/widget/TextView.java" <<'STUB'
package android.widget;
public class TextView {
    public void setText(CharSequence t) {}
    public boolean isShown() { return true; }
}
STUB
# View stub（SystemBridge.buildLogoView 返回 View 类型）。
cat > "$WORK/javastub/android/view/View.java" <<'STUB'
package android.view;
public class View {
    public View(android.content.Context c) {}
    public boolean isShown() { return true; }
    public void setScaleX(float s) {}
    public void setScaleY(float s) {}
    public void setTranslationX(float x) {}
    public void setTranslationY(float y) {}
    public void setRotation(float r) {}
    public void setAlpha(float a) {}
    public int getWidth() { return 0; }
    public android.content.res.Resources getResources() { return null; }
}
STUB
# SplashAnim 启动图动画 + SystemBridge 图标：ImageView stub（D8 排除，运行时用系统真类）。
cat > "$WORK/javastub/android/widget/ImageView.java" <<'STUB'
package android.widget;
public class ImageView extends android.view.View {
    public ImageView(android.content.Context c) { super(c); }
    public enum ScaleType { FIT_CENTER, CENTER_CROP, CENTER, FIT_XY }
    public void setImageBitmap(android.graphics.Bitmap b) {}
    public void setScaleType(ScaleType s) {}
    public void setAdjustViewBounds(boolean b) {}
}
STUB
# SystemBridge 图标解码：Bitmap/BitmapFactory/AssetManager。
cat > "$WORK/javastub/android/graphics/Bitmap.java" <<'STUB'
package android.graphics;
public class Bitmap {}
STUB
cat > "$WORK/javastub/android/graphics/BitmapFactory.java" <<'STUB'
package android.graphics;
import java.io.InputStream;
public class BitmapFactory {
    public static Bitmap decodeStream(InputStream is) { return null; }
}
STUB
cat > "$WORK/javastub/android/content/res/AssetManager.java" <<'STUB'
package android.content.res;
import java.io.InputStream;
public class AssetManager {
    public InputStream open(String name) throws java.io.IOException { return null; }
}
STUB
# SystemBridge 熄屏保持运行：PowerManager/WakeLock + Settings 常量。
cat > "$WORK/javastub/android/os/PowerManager.java" <<'STUB'
package android.os;
public class PowerManager {
    public static final int PARTIAL_WAKE_LOCK = 0x00000001;
    public WakeLock newWakeLock(int flags, String tag) { return new WakeLock(); }
    public boolean isIgnoringBatteryOptimizations(String pkg) { return false; }
    public static class WakeLock {
        public void setReferenceCounted(boolean b) {}
        public boolean isHeld() { return false; }
        public void acquire() {}
        public void release() {}
    }
}
STUB
cat > "$WORK/javastub/android/provider/Settings.java" <<'STUB'
package android.provider;
public class Settings {
    public static final String ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS = "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS";
    public static final String ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS = "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS";
}
STUB
cat > "$WORK/javastub/android/util/DisplayMetrics.java" <<'STUB'
package android.util;
public class DisplayMetrics {
    public int widthPixels;
}
STUB
cat > "$WORK/javastub/android/content/res/Resources.java" <<'STUB'
package android.content.res;
public class Resources {
    public android.util.DisplayMetrics getDisplayMetrics() { return null; }
}
STUB
# ExternalBrowser / SystemBridge：最小 Context/Intent/Uri stub（D8 排除，运行时用系统真类）。
cat > "$WORK/javastub/android/content/Context.java" <<'STUB'
package android.content;
public class Context {
    public static final String POWER_SERVICE = "power";
    public void startActivity(Intent intent) {}
    public Object getSystemService(String name) { return null; }
    public String getPackageName() { return ""; }
    public android.content.res.AssetManager getAssets() { return null; }
}
STUB
cat > "$WORK/javastub/android/content/Intent.java" <<'STUB'
package android.content;
public class Intent {
    public static final String ACTION_VIEW = "android.intent.action.VIEW";
    public static final int FLAG_ACTIVITY_NEW_TASK = 0x10000000;
    public Intent(String action) {}
    public Intent setData(android.net.Uri data) { return this; }
    public Intent setPackage(String pkg) { return this; }
    public Intent addFlags(int flags) { return this; }
}
STUB
cat > "$WORK/javastub/android/net/Uri.java" <<'STUB'
package android.net;
public class Uri {
    public static Uri parse(String s) { return null; }
}
STUB
# 用 find 自动收集全部 stub（新增 PowerManager/Settings/Bitmap/BitmapFactory/AssetManager/View 等），
# 避免每加一个 stub 就忘了加入 javac 列表。
mapfile -t STUB_FILES < <(find "$WORK/javastub" -name '*.java' -type f | sort)
javac -d "$WORK/javac" \
  "${STUB_FILES[@]}" \
  "$ROOT/src/com/sillytavern/mobile/RuntimeFetcher.java" \
  "$ROOT/src/com/sillytavern/mobile/CrashLogger.java" \
  "$ROOT/src/com/sillytavern/mobile/BackupBridge.java" \
  "$ROOT/src/com/sillytavern/mobile/SplashProgress.java" \
  "$ROOT/src/com/sillytavern/mobile/LogCleaner.java" \
  "$ROOT/src/com/sillytavern/mobile/SplashAnim.java" \
  "$ROOT/src/com/sillytavern/mobile/ExternalBrowser.java" \
  "$ROOT/src/com/sillytavern/mobile/BootStatus.java" \
  "$ROOT/src/com/sillytavern/mobile/HomeBridge.java" \
  "$ROOT/src/com/sillytavern/mobile/SystemBridge.java" \
  "$ROOT/src/com/sillytavern/mobile/RuntimePaths.java" \
  "$ROOT/src/com/sillytavern/mobile/ExtensionRestore.java"
# 关键修复：必须把所有 class（含匿名内部类如 RuntimeFetcher$1）都喂给 D8。
# 旧版只传两个 class，漏掉 Callable 匿名类 RuntimeFetcher$1，导致运行期
# NoClassDefFoundError 闪退。用 find 收集全部 class，一劳永逸。
# 排除 android.webkit.JavascriptInterface stub（运行时用系统真类）。
mapfile -t CLASS_FILES < <(find "$WORK/javac/com/sillytavern" -name '*.class' -type f | sort)
echo "  D8 输入 class: ${CLASS_FILES[@]##*/}"
java -cp "$TOOLS/r8.jar" com.android.tools.r8.D8 \
  --min-api 24 --output "$WORK/d8out" \
  "${CLASS_FILES[@]}"
cp "$WORK/d8out/classes.dex" "$WORK/decompiled/classes3.dex"
echo "  classes3.dex: $(stat -c%s "$WORK/decompiled/classes3.dex") bytes"

# ---- 4.3 原生首页 HomeActivity（Kotlin 预编译 dex）----
# Kotlin 源码见 src/com/sillytavern/mobile/HomeActivity.kt，
# 预编译产物 packs/kotlin/classes-home.dex（含 kotlin-stdlib），CI 直接用，无需装 Kotlin 编译器。
echo "=== [4.3/8] 注入原生首页 (Kotlin) ==="
if [ -f "$ROOT/packs/kotlin/classes-home.dex" ]; then
  cp -f "$ROOT/packs/kotlin/classes-home.dex" "$WORK/decompiled/classes4.dex"
  echo "  classes4.dex: $(stat -c%s "$WORK/decompiled/classes4.dex") bytes"
else
  echo "  ERROR: 缺少 packs/kotlin/classes-home.dex"; exit 1
fi
# Manifest: HomeActivity 设为 LAUNCHER
python3 "$ROOT/patches/patch_manifest.py" "$WORK/decompiled/AndroidManifest.xml"

# ---- 4.5 注入新版前端补丁（导入与导出分栏）----
echo "=== [4.4/8] 替换启动页 logo（去白底圆形图 + 动画）==="
if [ -f "$ROOT/patches/启动图/st_logo.png" ]; then
  cp -f "$ROOT/patches/启动图/st_logo.png" "$WORK/decompiled/assets/st_logo.png"
  echo "  启动图已替换 ($(stat -c%s "$WORK/decompiled/assets/st_logo.png") bytes)"
else
  echo "  (未找到 patches/启动图/st_logo.png，沿用原 logo)"
fi

echo "=== [4.5/8] 注入前端补丁 lan_button.js（导入与导出）==="
if [ -f "$ROOT/patches/lan_button.js" ]; then
  cp -f "$ROOT/patches/lan_button.js" "$WORK/decompiled/assets/patch/lan_button.js"
  # 图片懒加载占位图：把"图片"文件夹整体复制进 APK 持久保存（自动清理不删图片），
  # 再把占位图 SVG 转成 data URI 内联到前端，WebView 无需新增路径映射即可调用。
  if [ -d "$ROOT/patches/图片" ]; then
    mkdir -p "$WORK/decompiled/assets/patch/图片"
    cp -f "$ROOT/patches/图片/"* "$WORK/decompiled/assets/patch/图片/" 2>/dev/null || true
    python3 - "$WORK/decompiled/assets/patch/图片/placeholder.svg" "$WORK/decompiled/assets/patch/lan_button.js" <<'PY'
import sys, base64
svg_path, js_path = sys.argv[1], sys.argv[2]
try:
    with open(svg_path, 'rb') as f:
        b64 = base64.b64encode(f.read()).decode('ascii')
    uri = 'data:image/svg+xml;base64,' + b64
    with open(js_path, 'r', encoding='utf-8') as f:
        js = f.read()
    n = js.count('__ST_PLACEHOLDER_URI__')
    js = js.replace('__ST_PLACEHOLDER_URI__', uri)
    with open(js_path, 'w', encoding='utf-8') as f:
        f.write(js)
    print('  占位图已内联 (%d 处, data URI %d bytes)' % (n, len(uri)))
except Exception as e:
    print('  !! 占位图内联失败: %s' % e)
PY
  fi
  echo "  lan_button.js 已更新 ($(stat -c%s "$WORK/decompiled/assets/patch/lan_button.js") bytes)"
else
  echo "  (未找到 patches/lan_button.js，沿用原补丁)"
fi
# 后端优化：日志瘦身 + Node 堆上限（同样只改 patch 文件，不碰 dex）
if [ -f "$ROOT/patches/bootstrap.cjs" ]; then
  cp -f "$ROOT/patches/bootstrap.cjs" "$WORK/decompiled/assets/patch/bootstrap.cjs"
  echo "  bootstrap.cjs 已更新 ($(stat -c%s "$WORK/decompiled/assets/patch/bootstrap.cjs") bytes)"
else
  echo "  (未找到 patches/bootstrap.cjs，沿用原补丁)"
fi

# ---- 5. 移除内置 runtime.zip + 调整 apktool.yml ----
echo "=== [5/8] 移除内置 runtime.zip ==="
rm -f "$WORK/decompiled/assets/runtime.zip"
python3 - "$WORK/decompiled/apktool.yml" <<'PY'
import sys
p=sys.argv[1]; s=open(p).read()
s=s.replace('- assets/runtime.zip\n','')
open(p,'w').write(s)
print('  apktool.yml doNotCompress 已更新')
PY

# ---- 6. 重打包 ----
echo "=== [6/8] apktool 重打包 ==="
rm -f "$WORK/unsigned.apk"
java -jar "$TOOLS/apktool.jar" b "$WORK/decompiled" -o "$WORK/unsigned.apk"

# ---- 7. 准备 keystore（测试签名，可换正式 keystore）----
echo "=== [7/8] 准备签名密钥 ==="
KS="$ROOT/signing/test.jks"
if [ ! -f "$KS" ]; then
  mkdir -p "$ROOT/signing"
  keytool -genkeypair -v -keystore "$KS" -alias sillytavern \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass 123456 -keypass 123456 \
    -dname "CN=SillyTavern CI, OU=CI, O=CI, L=NA, ST=NA, C=CN" >/dev/null 2>&1
fi

# ---- 7.5 zipalign 对齐（必须在签名前！否则安装报
#      INSTALL_FAILED_INVALID_APK: Failed to extract native libraries, res=-2）----
echo "=== [7.5/8] zipalign 页对齐（签名前）==="
LD_LIBRARY_PATH="$TOOLS/za/lib64" "$TOOLS/za/zipalign" -p -f 4 \
  "$WORK/unsigned.apk" "$WORK/aligned.apk"

# ---- 7.6 apksigner 签名（v2/v3，高版本 Android 必需；jarsigner 只有 v1 会报
#      INSTALL_PARSE_FAILED_NO_CERTIFICATES: No signature version 2）----
echo "=== [7.6/8] apksigner 签名 (v2/v3) ==="
cp "$WORK/aligned.apk" "$OUT/SillyTavern-v1.6-online.apk"
java -jar "$TOOLS/apksigner.jar" sign \
  --ks "$KS" --ks-key-alias sillytavern \
  --ks-pass pass:123456 --key-pass pass:123456 \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  "$OUT/SillyTavern-v1.6-online.apk"
echo "  apksigner 签名完成"

# ---- 8. 校验产物 ----
echo "=== [8/8] 产物校验 ==="
SIZE=$(stat -c%s "$OUT/SillyTavern-v1.6-online.apk")
echo "  产物大小: $((SIZE/1048576)) MB ($SIZE bytes)"
unzip -l "$OUT/SillyTavern-v1.6-online.apk" | grep -q 'classes3.dex' && echo "  classes3.dex: OK"
unzip -l "$OUT/SillyTavern-v1.6-online.apk" | grep -q 'classes4.dex' && echo "  classes4.dex (原生首页): OK" || { echo "  ERROR: 缺少 classes4.dex"; exit 1; }
if unzip -l "$OUT/SillyTavern-v1.6-online.apk" | grep -q 'assets/runtime.zip'; then
  echo "  ERROR: 仍含内置 runtime.zip"; exit 1
else
  echo "  内置 runtime.zip: 已移除 OK"
fi
V2OK=$(java -jar "$TOOLS/apksigner.jar" verify --verbose "$OUT/SillyTavern-v1.6-online.apk" 2>&1 | grep -c "Verified using v2 scheme.*true" || true)
if [ "$V2OK" -lt 1 ]; then
  echo "  ERROR: v2 签名校验失败"; exit 1
fi
echo "  v2 签名: OK (v3 亦已启用)"
# 校验 .so 页对齐（防止安装报 Failed to extract native libraries）
python3 - "$OUT/SillyTavern-v1.6-online.apk" <<'PY'
import sys, zipfile, struct
p=sys.argv[1]
bad=[]
with open(p,"rb") as f, zipfile.ZipFile(p) as z:
    for i in z.infolist():
        if not i.filename.endswith('.so'): continue
        f.seek(i.header_offset); h=f.read(30)
        nl,el=struct.unpack_from('<HH',h,26)
        off=i.header_offset+30+nl+el
        if off % 4096: bad.append((i.filename, off%4096))
if bad:
    print("  ERROR: .so 未页对齐:", bad); sys.exit(1)
print("  .so 4096 页对齐: OK")
PY
echo ""
echo "=== 构建完成: $OUT/SillyTavern-v1.6-online.apk ==="
