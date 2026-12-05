# SillyBar 自构建工程（方案A：联网下载运行时版）

本目录是可复现的 APK 构建工程。构建出的 App **不内置 SillyTavern 运行时**，首次启动从本仓库下载 49 个分片（约 49MB）合并解压，APK 体积约 50MB。

## 构建原理

```
原版 APK（packs/1.0.0/apk-part-0~2，仓库已有）
   │ 合并 → MD5 校验 b16971f6...
   ▼
apktool 反编译 → smali
   │ patch_smali.py 注入下载逻辑
   │ RuntimeFetcher.java 编译为 classes3.dex
   │ 删除 assets/runtime.zip
   ▼
apktool 重打包 → jarsigner 签名 → out/SillyTavern-v1.6-online.apk
```

## 目录结构

```
build/
├── build.sh                         主构建脚本（8 步全流程）
├── README.md                        本说明
├── .github/workflows/build.yml      GitHub Actions 自动构建配置
├── patches/patch_smali.py           smali 注入脚本（幂等）
├── src/com/sillytavern/mobile/
│   └── RuntimeFetcher.java          下载器源码（ghproxy→raw，MD5校验）
└── signing/test.jks                 测试签名（首次构建自动生成）
```

## 触发自动构建

两种方式：

1. **手动**：仓库 Actions 页 → `Build SillyBar Online APK` → Run workflow
2. **自动**：push `build/**` 或 workflow 文件变更到 main 分支

构建产物在 Actions 运行页的 Artifacts（`SillyTavern-v1.6-online`，保留 90 天）。

## 本地构建

```bash
cd build
bash build.sh
# 产物: out/SillyTavern-v1.6-online.apk
```

依赖：Java JDK（javac）、Python3、curl、unzip。脚本会自动下载 apktool 和 R8。

## 下载策略（写死在 RuntimeFetcher.java）

首次启动按顺序尝试，任一成功即用：

1. `https://ghproxy.net/` + raw 地址（国内加速）
2. `https://gh-proxy.com/` + raw 地址
3. `https://raw.githubusercontent.com/`（国外原速兜底）

49 个分片合并后校验 MD5 `2a2287db30b1ffb9bb96794865fc6346`，不符则删除重下。已下载且校验通过则秒开。

## ⚠️ 签名说明

当前为**测试签名**，无法覆盖安装原版（会提示应用冲突，需先卸载，丢数据）。

要覆盖安装不丢数据，需用原证书签名。配置方式（二选一）：

- 把原 `sillybar.jks` 放到 `build/signing/` 并改 `build.sh` 里的 alias/密码
- 或用 GitHub Actions Secrets 存 base64 keystore，在 workflow 里解码后签名

原证书信息：SHA1 `50:89:C2:B3:CC:67:BD:8C:32:78:7F:40:45:73:00:7C:01:F3:4A:BF`（CN=Android Debug）。私钥需你自己提供。
