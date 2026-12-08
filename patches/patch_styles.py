#!/usr/bin/env python3
"""隐藏状态栏 + 适配挖孔屏/刘海屏。
在 AppTheme 中注入：
  windowFullscreen=true               隐藏状态栏（首页与酒馆全屏沉浸）
  windowLayoutInDisplayCutoutMode=shortEdges  内容延伸到挖孔两侧，不留黑边
幂等：重复执行不会叠加。
"""
import sys


def main():
    path = sys.argv[1]
    with open(path, encoding='utf-8') as f:
        s = f.read()

    items = [
        ('<item name="android:windowFullscreen">true</item>',
         'android:windowFullscreen'),
        ('<item name="android:windowLayoutInDisplayCutoutMode">shortEdges</item>',
         'android:windowLayoutInDisplayCutoutMode'),
    ]

    added = []
    for line, key in items:
        if key in s:
            continue  # 已存在，幂等跳过
        marker = '</style>'
        idx = s.find(marker)
        if idx < 0:
            print('[warn] no </style> found, skip', key)
            continue
        s = s[:idx] + '        ' + line + '\n    ' + s[idx:]
        added.append(key)

    with open(path, 'w', encoding='utf-8') as f:
        f.write(s)
    print('[ok] styles.xml fullscreen/cutout injected' if added
          else '[skip] styles.xml already patched')


if __name__ == '__main__':
    main()
