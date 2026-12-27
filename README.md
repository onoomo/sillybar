# SillyBar（SillyTavern 安卓联网版）

基于 SillyTavern 的安卓打包版。**本体约 50MB**，不内置运行时；首次启动从网络下载 49 个分片 runtime（约 49MB）到本地后即可离线使用。

## ★ 带首页版自构建（当前主用）

本仓库提供三套构建体系：

| 构建 | 源码 | 脚本 | CI workflow | 产物 | Release |
|---|---|---|---|---|---|
| **带首页 · 多下载源可切换** | `home-srcpick/`（完整反编译工程） | `build-srcpick.sh` | `build-srcpick.yml` | `out/SillyBar-srcpick.apk` | `srcpick-latest` |
| 带首页 · 优先 Gitee（无下载源菜单） | `home-edition/`（完整反编译工程） | `build-home.sh` | `build-home.yml` | `out/SillyBar-home.apk` | `home-latest` |
| 无首页官方联网版（保留） | `src/` + `patches/` | `build.sh` | `build.yml`（仅手动触发） | `out/SillyTavern-v1.6-online.apk` | 版本号标签 |

**多下载源版说明**（`home-srcpick/`）：源码来自一份已验证可正常启动的成品 APK 反编译，从它重汇编出的 4 个 dex 与原成品字节级完全一致（已校验），因此能稳定启动。首页「界面开关」上方提供「下载源（下次下载生效）」一行，点击弹出 5 项单选：自动（Gitee优先）/ Gitee / GitHub直连 / gh-proxy / ghfast，选中的源排到下载队列首位。

```bash
bash build-srcpick.sh   # 产物：out/SillyBar-srcpick.apk
```

带首页版特点：

- **原生首页**：`HomeActivity` 作为 LAUNCHER，可启动酒馆（图1风格首页）
- 首次进入显示「请选择版本（点击选择）」，未选版本时右上角隐藏徽章
- 选择版本 / 新建实例后自动下载；下载完成自动刷新为「已就绪」（无需重启）
- **下载固定优先走 Gitee**，失败依次回退 GitHub / ghfast
- **1 分片 × 8 线程**下载，降低断流
- **冷启动提速**：首页 0ms 触发 `:node` 后台预热、300ms 首次就绪轮询、`bootstrap.cjs` no-ICU 补丁指纹缓存；`assets/patch/bootstrap.cjs` MD5 `aa2911d5…`（详见 `启动流程优化说明.md`）

一键本地构建（依赖 JDK 17 / python3 / curl / unzip，工具自动下载到 `.tools/`）：

```bash
bash build-home.sh
# 产物：out/SillyBar-home.apk
```

推送 `home-edition/` 或 `build-home.sh` 到 `main` 会自动触发 `build-home.yml`，上传 Artifact 并发布 Release（标签 `home-latest`）。

**签名说明（多下载源版）**：仓库内置 `signing/release.jks.b64`，`build-srcpick.sh` 在 CI/本地构建时自动恢复固定签名（证书 SHA256 `ea8bc5c5…a3b8`，alias `dsh`），**可与已交付版同签名覆盖安装、不丢数据**。也可用仓库 Secret `KEYSTORE_B64` / `KS_ALIAS` / `KS_PASS` 覆盖（优先级更高）。最新源码已同步：分区标题可点击折叠并持久化、外置浏览器启动修复、LAN/后台运行/维护收进「高级」、冷启动透明窗口 + 诊断红屏、隐藏导航栏、深色弹窗。

以下为原有官方联网版（无首页）构建说明：

## ⚠️ 源码真源说明（改动前必读）

本仓库存在两套源码，**当前交付的 APK 只由 `home-srcpick/` 构建**：

| 路径 | 性质 | 是否影响产物 |
|---|---|---|
| `home-srcpick/smali_classes*/` | **唯一真源**，反编译后的 smali，`build-srcpick.sh` 直接打包 | ✅ 改这里才生效 |
| `src/**/*.java` / `*.kt` | 历史 Java 源码，仅供阅读/参考 | ❌ 改这里**不生效** |

- 要改首页/下载器/桥接逻辑，必须改 `home-srcpick/` 下对应的 `.smali`。
- `src/` 里的 Java 仅作对照，与 smali 内容可能不完全同步；改动 smali 时建议顺手同步对应 Java 以免误导（但编译产物只认 smali）。
- 构建前 `build-srcpick.sh` 会用 `scripts/verify_smali.py` 做静态校验，拦截跨类访问非 public 字段、invoke 指令类型错误等易崩溃问题。

## 目录结构

```
.
├── .github/workflows/build.yml   # GitHub Actions 自动构建 + Release 发布
├── build.sh                       # 一键构建脚本（唯一入口）
├── version.txt                    # 版本号，决定 Release 标签
├── src/                           # Java 桥源码
│   └── com/sillytavern/mobile/
│       ├── RuntimeFetcher.java    # 分片下载器（镜像回退 + 断点续传）
│       ├── BackupBridge.java      # 备份导入导出 / 图片管理 / 性能配置
│       ├── SplashProgress.java    # 启动进度条
│       ├── CrashLogger.java       # 崩溃日志
│       └── LogCleaner.java        # 启动清理旧日志
├── patches/
│   ├── patch_smali.py             # smali 注入（下载器/桥/进度/日志清理）
│   ├── apply_icon.py              # 透明图标替换
│   ├── lan_button.js              # 设置面板 + 全部前端增强
│   ├── bootstrap.cjs              # 后端启动优化（V8 堆/日志瘦身）
│   └── 图片/placeholder.svg       # 图片懒加载占位图
├── icons/res/                     # 透明去白底图标（5 档密度）
├── packs/                         # 分发数据：原版 APK 分片 + 各版本 runtime 分片
└── _archive/                      # 旧版文件归档（不参与构建，仅留档）
```

## 自动构建（推荐）

推送到 `main` 或手动在 Actions 页面点 **Run workflow** 即触发构建：

1. 拉取原版 APK 三分片（来自 `packs/1.0.0/`）合并
2. apktool 反编译 → 应用透明图标 → 注入 smali 补丁
3. 编译 Java 桥 → D8 打成 `classes3.dex`
4. 注入前端/后端补丁，移除内置 `runtime.zip`
5. zipalign 对齐 → apksigner v1/v2/v3 签名
6. 校验产物 → 上传 Artifact → 发布 Release

改版本号只需改 `version.txt`，Release 标签随之更新。

## 本地构建

```bash
# 依赖：JDK 17、python3、curl、unzip
bash build.sh
# 产物：out/SillyTavern-v1.6-online.apk
```

脚本会自动下载 apktool / R8 / zipalign / apksigner 到 `.tools/`（带缓存）。

## 主要功能

- **联网 runtime**：Gitee → ghproxy.net → gh-proxy.com → raw 多级镜像自动回退，逐片精确大小校验 + MD5 校验 + 断点续传
- **设置面板**（最近聊天设置）：外部存储权限、存储瘦身、局域网访问、导入与导出、图片管理、性能优化（角色并发自动/2/4/8）
- **界面优化**：夜间模式、图片懒加载、长对话防卡顿、回车发送、后台省电、字号、动画、全面屏、触控
- **后端优化**：V8 堆上限 512MB、日志瘦身、启动自动清理旧日志

## 安装注意

- **同签名覆盖安装**：CI 构建用仓库 Secret `SIGNING_KEYSTORE_B64` 恢复固定证书（SHA256 `fc834ef2…9cf8`），与 v1.0.1 正式版一致，可直接覆盖安装、不丢角色卡数据。本地构建会自动复用 `signing/test.jks`，规则一致。
- runtime 首次启动需联网下载；国内加速依赖 Gitee 仓库 `ST-jianjing` 保持公开
- 聊天图片按角色分文件夹存储（`user/images/{角色名}/`），由酒馆原生支持；系统不会自动删除图片，仅手动管理

## 关于旧版

`_archive/` 保存了整理前的旧构建脚本与旧版源码（根目录旧版 + `build/` 旧目录），仅作留档，不参与构建。需要追溯历史可查阅该目录或 git 提交记录。
