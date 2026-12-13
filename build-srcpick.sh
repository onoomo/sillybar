#!/usr/bin/env bash
# ============================================================
# SillyBar「带首页 · 多下载源可切换」版 可复现构建脚本
#
# 从本仓库 home-srcpick/ 下的完整反编译源码工程出发，重建出：
#   - 原生首页（HomeActivity 作为 LAUNCHER，可启动酒馆）
#   - 「界面开关」上方「下载源（下次下载生效）」一行，点击弹出 6 项单选：
#       自动（Gitee优先）/ 混合（4线并发）/ Gitee / GitHub直连 / gh-proxy / ghfast
#   - MirrorConfig 读取选择：普通模式把选中的源排到下载队列首位；
#       混合模式让不同分片走不同线路(Gitee/GitHub直连/gh-proxy/ghfast)并发竞速
#   - 1 分片 × 8 线程下载，下载完成自动刷新为“已就绪”
#   - 核心酒馆文件原版未动（bootstrap.cjs MD5 d095568f…）
#
# 说明：home-srcpick 源码来自一份已验证可正常启动的成品 APK 反编译，
#       从它重汇编出的 4 个 dex 与原成品字节级完全一致。
#
# 用法（本地或 CI）：
#   bash build-srcpick.sh
# 产物：
#   out/SillyBar-srcpick.apk
#
# 签名：现场生成测试签名（每次构建证书不同，无法覆盖安装；
#       如需同签名覆盖安装，请把正式 keystore 放到 signing/release.jks
#       并设置环境变量 KS_PATH / KS_ALIAS / KS_PASS）。
# ============================================================
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/home-srcpick"
WORK="$ROOT/.work-srcpick"
OUT="$ROOT/out"
TOOLS="$ROOT/.tools"
mkdir -p "$WORK" "$OUT" "$TOOLS"

echo "=== [0/6] 环境检查 ==="
java -version 2>&1 | head -1
python3 --version

# ---------- 工具准备（带缓存）----------
if [ ! -f "$TOOLS/apktool.jar" ]; then
  echo "=== 下载 apktool 2.9.3 ==="
  curl -fsSL --retry 5 -o "$TOOLS/apktool.jar" \
    "https://github.com/iBotPeaches/Apktool/releases/download/v2.9.3/apktool_2.9.3.jar"
fi
if [ ! -f "$TOOLS/za/zipalign" ]; then
  echo "=== 下载 zipalign (build-tools 33.0.2) ==="
  curl -fsSL --retry 5 -o "$TOOLS/bt.zip" \
    "https://dl.google.com/android/repository/build-tools_r33.0.2-linux.zip"
  unzip -o -q "$TOOLS/bt.zip" -d "$TOOLS/bt"
  mkdir -p "$TOOLS/za/lib64"
  cp "$TOOLS/bt/android-13/zipalign" "$TOOLS/za/zipalign"
  cp "$TOOLS/bt/android-13/lib64/libc++.so" \
     "$TOOLS/bt/android-13/lib64/libc++.so.1" "$TOOLS/za/lib64/" 2>/dev/null || true
  chmod +x "$TOOLS/za/zipalign"
  rm -rf "$TOOLS/bt" "$TOOLS/bt.zip"
fi
if [ ! -f "$TOOLS/apksigner.jar" ]; then
  echo "=== 下载 apksigner (build-tools 33.0.2) ==="
  curl -fsSL --retry 5 -o "$TOOLS/bt2.zip" \
    "https://dl.google.com/android/repository/build-tools_r33.0.2-linux.zip"
  unzip -o -q "$TOOLS/bt2.zip" -d "$TOOLS/bt2"
  cp "$TOOLS/bt2/android-13/lib/apksigner.jar" "$TOOLS/apksigner.jar"
  chmod +x "$TOOLS/apksigner.jar"
  rm -rf "$TOOLS/bt2" "$TOOLS/bt2.zip"
fi

# ---------- 1. 校验源码工程 ----------
echo "=== [1/6] 校验源码工程 ==="
test -f "$SRC/apktool.yml" || { echo "ERROR: 缺少 home-srcpick/apktool.yml"; exit 1; }
test -d "$SRC/smali_classes4" || { echo "ERROR: 缺少 smali_classes4"; exit 1; }
CORE_MD5=$(md5sum "$SRC/assets/patch/bootstrap.cjs" | awk '{print $1}')
echo "  核心文件 bootstrap.cjs MD5: $CORE_MD5"
if [ "$CORE_MD5" != "d095568fe681f2b78a45cbeb1426c0e4" ]; then
  echo "  ERROR: 核心酒馆文件被改动，拒绝构建"; exit 1
fi
# 静态校验 smali：拦截跨类访问非public字段 / invoke-direct 误调 virtual 方法
# （对应曾出现的 IllegalAccessError / IncompatibleClassChangeError 线上崩溃）
echo "  ---- smali 静态校验 ----"
python3 "$ROOT/scripts/verify_smali.py" "$SRC" || {
  echo "  ERROR: smali 静态校验未通过，拒绝构建"; exit 1
}

# ---------- 2. 重打包 ----------
echo "=== [2/6] apktool 重打包 ==="
rm -f "$WORK/unsigned.apk"
java -jar "$TOOLS/apktool.jar" b "$SRC" -o "$WORK/unsigned.apk" --use-aapt2

# ---------- 3. zipalign 页对齐（签名前）----------
echo "=== [3/6] zipalign 页对齐 ==="
LD_LIBRARY_PATH="$TOOLS/za/lib64" "$TOOLS/za/zipalign" -p -f 4 \
  "$WORK/unsigned.apk" "$WORK/aligned.apk"

# ---------- 4. 准备签名密钥 ----------
# 优先级：① CI Secret 恢复的 signing/release.jks（KS_PATH 指定）
#        ② 仓库内 signing/release.jks.b64（随源码入库，保证 CI 构建同签名可覆盖）
#        ③ 现场生成测试签名（无法覆盖安装）
echo "=== [4/6] 签名密钥 ==="
KS="${KS_PATH:-$ROOT/signing/release.jks}"
ALIAS="${KS_ALIAS:-dsh}"
PASS="${KS_PASS:-123456}"
B64="$ROOT/signing/release.jks.b64"
if [ ! -f "$KS" ] && [ -z "${KS_PATH:-}" ] && [ -f "$B64" ]; then
  mkdir -p "$(dirname "$KS")"
  echo "  从 signing/release.jks.b64 恢复固定签名（可覆盖安装）"
  base64 -d "$B64" > "$KS"
fi
if [ ! -f "$KS" ]; then
  mkdir -p "$(dirname "$KS")"
  echo "  未找到固定 keystore，现场生成测试签名（无法覆盖安装）"
  keytool -genkeypair -v -keystore "$KS" -alias "$ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$PASS" -keypass "$PASS" \
    -dname "CN=SillyBar Home CI, OU=Home, O=SillyBar, L=NA, ST=NA, C=CN" \
    >/dev/null 2>&1
else
  echo "  使用指定 keystore: $KS (alias=$ALIAS)"
fi

# ---------- 5. apksigner 签名（v1/v2/v3）----------
echo "=== [5/6] apksigner 签名 (v1/v2/v3) ==="
APK="$OUT/SillyBar-srcpick.apk"
cp "$WORK/aligned.apk" "$APK"
java -jar "$TOOLS/apksigner.jar" sign \
  --ks "$KS" --ks-key-alias "$ALIAS" \
  --ks-pass "pass:$PASS" --key-pass "pass:$PASS" \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  "$APK"

# ---------- 6. 产物校验 ----------
echo "=== [6/6] 产物校验 ==="
SIZE=$(stat -c%s "$APK")
echo "  产物大小: $((SIZE/1048576)) MB ($SIZE bytes)"
unzip -l "$APK" | grep -q 'classes4.dex' \
  && echo "  原生首页 classes4.dex: OK" \
  || { echo "  ERROR: 缺少 classes4.dex"; exit 1; }
# 多下载源代码校验：源码工程中 MirrorConfig 与 UI 入口须存在
test -f "$SRC/smali_classes3/com/sillytavern/mobile/MirrorConfig.smali" \
  && grep -q 'MirrorConfig;->load' "$SRC/smali_classes3/com/sillytavern/mobile/RuntimeFetcher.smali" \
  && grep -q 'openDownloadSourceMenu' "$SRC/smali_classes4/com/sillytavern/mobile/HomeActivity.smali" \
  && echo "  多下载源切换(MirrorConfig + UI): OK" \
  || { echo "  ERROR: 缺少多下载源切换代码"; exit 1; }
java -jar "$TOOLS/apksigner.jar" verify --verbose "$APK" 2>&1 \
  | grep -q "Verified using v2 scheme.*true" \
  && echo "  v2 签名: OK" \
  || { echo "  ERROR: v2 签名失败"; exit 1; }
java -jar "$TOOLS/apksigner.jar" verify --verbose "$APK" 2>&1 \
  | grep -q "Verified using v3 scheme.*true" \
  && echo "  v3 签名: OK" \
  || { echo "  ERROR: v3 签名失败"; exit 1; }
OUT_MD5=$(unzip -p "$APK" assets/patch/bootstrap.cjs | md5sum | awk '{print $1}')
[ "$OUT_MD5" = "d095568fe681f2b78a45cbeb1426c0e4" ] \
  && echo "  核心文件 MD5: OK ($OUT_MD5)" \
  || { echo "  ERROR: 产物核心文件 MD5 不符"; exit 1; }
# .so 页对齐校验（防止 INSTALL_FAILED_INVALID_APK）
python3 - "$APK" <<'PY'
import sys, zipfile, struct
p=sys.argv[1]; bad=[]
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
# 统一交付路径：固定复制到 /workspace/SillyBar-srcpick.apk，避免 out/ 与交付路径两处混淆
DELIVER="/workspace/SillyBar-srcpick.apk"
if [ -d /workspace ]; then
  cp "$APK" "$DELIVER"
  echo "  交付副本: $DELIVER (MD5 $(md5sum "$DELIVER" | awk '{print $1}'))"
fi
echo ""
echo "=== 构建完成: $APK ==="
