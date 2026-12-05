# sillybar — SillyTavern 酒馆 App

独立离线版 SillyTavern（v1.6 slim），无需 Termux / 服务器，安装即用。

## 最新版本：1.0.0（自构建）

- 独立 APK：`SillyTavern-v1.6-slim.apk`，约 118 MB
- 含：通知栏权限、外部存储权限、局域网保活、设置分栏折叠 + 滚动条、外部存储读写实测等全部改动
- 签名证书 SHA1 `5089c2b3…34abf`，可直接覆盖安装，不丢角色卡/配置/聊天记录

## 下载 APK

GitHub 单文件上限约 50 MB，本 APK 118 MB，已切成 **3 个大分片**（每片约 39 MB）放在
[`packs/1.0.0/`](packs/1.0.0/)：`apk-part-0`、`apk-part-1`、`apk-part-2`。

下载基址：`https://raw.githubusercontent.com/onoomo/sillybar/main/packs/1.0.0/`

### 一键下载 + 合并（Python，推荐）

```bash
python3 - <<'PY'
import urllib.request
base = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/1.0.0/"
with open("SillyTavern-v1.6-slim.apk", "wb") as out:
    for i in range(3):
        print("downloading apk-part-%d" % i)
        out.write(urllib.request.urlopen(base + "apk-part-%d" % i).read())
print("done -> SillyTavern-v1.6-slim.apk")
PY
```

合并后校验 MD5：`b16971f6790ab710d06b5e29c5ccb1fd`

### Windows 命令行合并

先下载 3 个文件到同一目录，然后：

```bat
copy /b apk-part-0+apk-part-1+apk-part-2 SillyTavern-v1.6-slim.apk
```

> 兼容：`packs/1.0.0/` 里还保留了旧版 12 片（`1.0.0.part00`~`part11`）+ `manifest.json`，
> 供 App 内在线下载使用，效果相同。

## 安装

把合并得到的 `SillyTavern-v1.6-slim.apk` 传到手机，直接安装（允许安装未知来源应用）。
覆盖安装不会丢失数据。

## 使用说明

详见 Releases 页面与 App 内「最近聊天设置」弹窗。
