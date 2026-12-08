#!/usr/bin/env bash
# ============================================================
# 重新生成 packs/kotlin/classes-home.dex（原生首页 HomeActivity）
#
# 为什么要单独脚本：
#   build.sh 直接复制这个预编译 dex，CI 不会现场编译 Kotlin。
#   修改 HomeActivity.kt 后必须手动跑本脚本重新生成 dex 并提交。
#
# 依赖（本机一次性）：
#   - Kotlin 1.9.24 编译器：/tmp/kc1924dist/kotlinc
#     （从 https://github.com/JetBrains/kotlin/releases 下载 kotlin-compiler 1.9.24）
#   - stub 目录：假设已经在 /tmp/homecheck/ktcp（编译好的 android/org/json/BackupBridge/ExternalBrowser class）
#   - D8：仓库 .tools/r8.jar
#   - kotlin-stdlib.jar：Kotlin 编译器自带
#
# 关键坑（务必牢记）：
#   1. stub 里的类只是编译期 classpath，绝不打进 dex；D8 只喂 HomeActivity 的 class + stdlib。
#   2. 只能引用真机 Android 真实存在的类。历史上 stub 伪造了 ScrollView$LayoutParams，
#      但真机 ScrollView 继承 FrameLayout、没有这个内部类，导致启动即
#      NoClassDefFoundError。首页 linear layout 参数统一用 ViewGroup.LayoutParams。
#   3. 必须加 -Xlambdas=class，避免 invokedynamic（Android 上需要 desugar 才有）。
#   4. Kotlin stdlib 必须一起喂给 D8，否则运行期缺 kotlin.jvm.internal.*。
# ============================================================
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KC_BIN="${KC_BIN:-/tmp/kc1924dist/kotlinc/bin/kotlinc}"
STDLIB="${STDLIB:-/tmp/kc1924dist/kotlinc/lib/kotlin-stdlib.jar}"
KTCP="${KTCP:-/tmp/homecheck/ktcp}"
R8="$ROOT/.tools/r8.jar"
SRC="$ROOT/src/com/sillytavern/mobile/HomeActivity.kt"
OUT="$ROOT/packs/kotlin/classes-home.dex"

[ -x "$KC_BIN" ] || { echo "ERROR: 找不到 kotlinc: $KC_BIN"; exit 1; }
[ -f "$STDLIB" ] || { echo "ERROR: 找不到 kotlin-stdlib.jar: $STDLIB"; exit 1; }
[ -d "$KTCP" ] || { echo "ERROR: 找不到 stub classpath: $KTCP"; exit 1; }
[ -f "$R8" ] || { echo "ERROR: 找不到 D8: $R8"; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/classes" "$TMP/dex"

echo "=== 1/3 kotlinc 编译 HomeActivity.kt ==="
"$KC_BIN" -no-stdlib -Xlambdas=class -cp "$KTCP:$STDLIB" "$SRC" -d "$TMP/classes"

echo "=== 2/3 D8 合成 dex（HomeActivity class + kotlin-stdlib）==="
CF=($(find "$TMP/classes" -name '*.class' -type f | sort))
java -cp "$R8" com.android.tools.r8.D8 --min-api 24 --output "$TMP/dex" "${CF[@]}" "$STDLIB"

echo "=== 3/3 校验并落盘 ==="
if strings "$TMP/dex/classes.dex" | grep -q 'ScrollView\$LayoutParams'; then
  echo "ERROR: dex 仍引用不存在的 ScrollView\$LayoutParams，请检查源码"; exit 1
fi
for c in 'ViewGroup\$LayoutParams' 'CompoundButton\$OnCheckedChangeListener' 'StateListAnimator'; do
  strings "$TMP/dex/classes.dex" | grep -q "$c" || { echo "WARN: 未找到预期引用 $c"; }
done
cp "$TMP/dex/classes.dex" "$OUT"
echo "完成: $OUT ($(stat -c%s "$OUT") bytes, MD5 $(md5sum "$OUT" | awk '{print $1}'))"
