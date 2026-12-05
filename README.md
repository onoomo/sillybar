# sillybar — SillyTavern 酒馆 App

独立离线版 SillyTavern（v1.6 slim），无需 Termux / 服务器，安装即用。

## 最新版本：1.0.0（自构建）

- 独立 APK：`SillyTavern-v1.6-slim.apk`，约 118 MB
- 含：通知栏权限、外部存储权限、局域网保活、设置分栏折叠 + 滚动条、外部存储读写实测等全部改动
- 签名证书 SHA1 `5089c2b3…34abf`，可直接覆盖安装，不丢角色卡/配置/聊天记录

## 下载 APK

GitHub 仓库单文件上限 100 MB，本 APK 有 118 MB，无法作为单个文件放进仓库，
因此已切成 **12 个分片** 存放在 [`packs/1.0.0/`](packs/1.0.0/)：

直接下载基址：
`https://raw.githubusercontent.com/onoomo/sillybar/main/packs/1.0.0/`

### 一键合并（Python）

```bash
# 在任意空目录执行，需 Python 3
python3 - <<'PY'
import urllib.request
base = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/1.0.0/"
with open("SillyTavern-v1.6-slim.apk", "wb") as out:
    for i in range(12):
        name = f"1.0.0.part{i:02d}"
        print("downloading", name)
        out.write(urllib.request.urlopen(base + name).read())
print("done -> SillyTavern-v1.6-slim.apk")
PY
```

合并后校验 MD5：`b16971f6790ab710d06b5e29c5ccb1fd`

### 一键合并（Windows 命令行）

```bat
copy /b 1.0.0.part00+1.0.0.part01+1.0.0.part02+1.0.0.part03+1.0.0.part04+1.0.0.part05+1.0.0.part06+1.0.0.part07+1.0.0.part08+1.0.0.part09+1.0.0.part10+1.0.0.part11 SillyTavern-v1.6-slim.apk
```

## 安装

把合并得到的 `SillyTavern-v1.6-slim.apk` 传到手机，直接安装（允许安装未知来源应用）。
覆盖安装不会丢失数据。

## 使用说明

详见 Releases 页面与 App 内「最近聊天设置」弹窗。
