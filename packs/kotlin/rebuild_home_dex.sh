#!/usr/bin/env bash
# ============================================================
# 重新生成 packs/kotlin/classes-home.dex（原生首页 HomeActivity）
#
# 为什么要单独脚本：
#   build.sh 直接复制这个预编译 dex，CI 不会现场编译 Kotlin。
#   修改 HomeActivity.kt 后必须手动跑本脚本重新生成 dex 并提交。
#
# 依赖（本机一次性）：
#   - Kotlin 1.9.24 编译器：默认 /tmp/kc1924dist/kotlinc，可用 KC_BIN 覆盖
#     （从 https://github.com/JetBrains/kotlin/releases 下载 kotlin-compiler 1.9.24）
#   - D8：仓库 .tools/r8.jar
#   - JDK（javac/java）
#
# 本脚本自包含：stub 源码随仓库放在 packs/kotlin/stub/，
#   桥接类源码用仓库 src/com/sillytavern/mobile/{BackupBridge,ExternalBrowser}.java，
#   无需任何 /tmp 临时目录。
#
# ============ KeyError 血泪史（务必牢记，别再踩）============
#   stub 只是编译期 classpath，绝不能打进 dex；D8 只喂 HomeActivity 的 class + stdlib。
#   stub 里的方法签名必须与真机 Android API 完全一致，否则运行期 NoSuchMethodError/
#   NoClassDefFoundError 启动即崩。已经踩过的坑：
#   1. ScrollView$LayoutParams  —— 真机 ScrollView 继承 FrameLayout，无此内部类。
#      首页布局参数一律用 ViewGroup.LayoutParams。
#   2. Switch$OnCheckedChangeListener —— 真机接口在 CompoundButton 上。
#   3. Button.setStateListAnimator(Object) —— 真机签名参数是 StateListAnimator。
#   4. AlertDialog.Builder(Context) —— 不是 Builder(Object)。
#   5. Handler.post(Runnable) —— 真机返回 boolean，stub 写成 void 会 NoSuchMethodError。
#   6. Switch.setOnCheckedChangeListener(CompoundButton$OnCheckedChangeListener)。
#   另外必须加 -Xlambdas=class 避免 invokedynamic；kotlin-stdlib 必须一起喂给 D8。
# ============================================================
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KTDIR="$ROOT/packs/kotlin"
KC_BIN="${KC_BIN:-/tmp/kc1924dist/kotlinc/bin/kotlinc}"
STDLIB="${STDLIB:-/tmp/kc1924dist/kotlinc/lib/kotlin-stdlib.jar}"
R8="$ROOT/.tools/r8.jar"
SRC="$ROOT/src/com/sillytavern/mobile/HomeActivity.kt"
STUB="$KTDIR/stub"
OUT="$KTDIR/classes-home.dex"

[ -x "$KC_BIN" ] || { echo "ERROR: 找不到 kotlinc: $KC_BIN（用 KC_BIN= 指定）"; exit 1; }
[ -f "$STDLIB" ] || { echo "ERROR: 找不到 kotlin-stdlib.jar: $STDLIB（用 STDLIB= 指定）"; exit 1; }
[ -f "$R8" ] || { echo "ERROR: 找不到 D8: $R8"; exit 1; }
[ -d "$STUB" ] || { echo "ERROR: 找不到 stub: $STUB"; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/cp" "$TMP/classes" "$TMP/dex"

echo "=== 1/4 编译 stub + 桥接类 → classpath（不进 dex）==="
find "$STUB" -name '*.java' > "$TMP/stubs.list"
javac -d "$TMP/cp" @"$TMP/stubs.list" \
  "$ROOT/src/com/sillytavern/mobile/RuntimePaths.java" \
  "$ROOT/src/com/sillytavern/mobile/BackupBridge.java" \
  "$ROOT/src/com/sillytavern/mobile/ExternalBrowser.java" \
  "$ROOT/src/com/sillytavern/mobile/HomeBridge.java" \
  "$ROOT/src/com/sillytavern/mobile/SystemBridge.java"

echo "=== 2/4 kotlinc 编译 HomeActivity.kt ==="
"$KC_BIN" -no-stdlib -Xlambdas=class -cp "$TMP/cp:$STDLIB" "$SRC" -d "$TMP/classes"

echo "=== 3/4 D8 合成 dex（HomeActivity class + kotlin-stdlib）==="
CF=($(find "$TMP/classes" -name '*.class' -type f | sort))
java -cp "$R8" com.android.tools.r8.D8 --min-api 24 --output "$TMP/dex" "${CF[@]}" "$STDLIB"

echo "=== 4/4 校验并落盘 ==="
if strings "$TMP/dex/classes.dex" | grep -q 'ScrollView\$LayoutParams'; then
  echo "ERROR: dex 仍引用不存在的 ScrollView\$LayoutParams，请检查源码"; exit 1
fi
# 用 javap 校验关键签名（对编译出的 class）
SIG=$(javap -c -p "$TMP/classes/com/sillytavern/mobile/HomeActivity.class" 2>/dev/null | grep -o 'Handler.post:[^ ]*' | head -1 || true)
echo "  Handler.post 引用: ${SIG:-<未在 HomeActivity 主类直接调用>}"
cp "$TMP/dex/classes.dex" "$OUT"
echo "完成: $OUT ($(stat -c%s "$OUT") bytes, MD5 $(md5sum "$OUT" | awk '{print $1}'))"
