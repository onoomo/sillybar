#!/usr/bin/env python3
"""把自定义透明 PNG 图标应用到反编译目录，替换原自适应图标。"""
import os
import shutil
import sys

decompiled = sys.argv[1]
icon_root = sys.argv[2]  # icons/res

res = os.path.join(decompiled, "res")

# 1) 删除原自适应图标 / layer-list XML（否则与 PNG 同资源名冲突）
for d in ("mipmap-anydpi-v26", "mipmap-hdpi", "mipmap-mdpi",
          "mipmap-xhdpi", "mipmap-xxhdpi", "mipmap-xxxhdpi"):
    folder = os.path.join(res, d)
    if not os.path.isdir(folder):
        continue
    for name in ("ic_launcher.xml", "ic_launcher_round.xml"):
        p = os.path.join(folder, name)
        if os.path.isfile(p):
            os.remove(p)
            print("  删除", os.path.join(d, name))

# 2) 复制透明 PNG 位图图标到各密度目录
copied = 0
for d in ("mdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi"):
    src_folder = os.path.join(icon_root, "mipmap-" + d)
    if not os.path.isdir(src_folder):
        continue
    dst_folder = os.path.join(res, "mipmap-" + d)
    os.makedirs(dst_folder, exist_ok=True)
    for name in ("ic_launcher.png", "ic_launcher_round.png"):
        shutil.copy2(os.path.join(src_folder, name), os.path.join(dst_folder, name))
        copied += 1
print(f"  已应用 {copied} 个图标 PNG")

# 3) 从 public.xml 移除旧 drawable/color 图标资源引用（保留也无害，但清理更干净）
#    注意：public.xml 的 id 是固定的，删除需谨慎；这里保留不动，避免资源 id 错乱。
