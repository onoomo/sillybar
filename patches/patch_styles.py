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

    # windowBackground/statusBarColor 原为 @color/bg(#ff121218 深黑)，
    # fullscreen + 挖孔屏下顶部挖孔区透出的就是该黑色，形成一条黑顶栏。
    # 改为米白，与首页浅色模式一致（深色模式由首页运行时 setWindowBgColor 覆盖）。
    import re as _re
    s = _re.sub(r'(<item name="android:windowBackground">)[^<]*(</item>)',
                r'\1@color/window_bg\2', s)
    s = _re.sub(r'(<item name="android:statusBarColor">)[^<]*(</item>)',
                r'\1@color/window_bg\2', s)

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

    # 透明主题：MainActivity 为防冻结需保持前台直到 Node 就绪，但若用 AppTheme 的米白
    # windowBackground，启动第一帧会露出白屏、随后透出黑底，形成切换版本时"闪一下"。
    # 给 MainActivity 单独用透明主题：窗口从创建第一帧就完全透明，用户透过它始终看到
    # 下面的首页，既保持前台防冻结、又杜绝白屏/黑屏闪现。继承 AppTheme 的全屏/挖孔设置。
    if 'name="TransparentTheme"' not in s:
        transparent = '''    <style name="TransparentTheme" parent="AppTheme">
        <item name="android:windowBackground">@null</item>
        <item name="android:windowIsTranslucent">true</item>
    </style>
'''
        idx = s.rfind('</resources>')
        if idx >= 0:
            s = s[:idx] + transparent + s[idx:]
            print('[ok] TransparentTheme added')
        else:
            print('[warn] no </resources> for TransparentTheme')
    else:
        print('[skip] TransparentTheme already present')

    with open(path, 'w', encoding='utf-8') as f:
        f.write(s)
    print('[ok] styles.xml fullscreen/cutout injected' if added
          else '[skip] styles.xml already patched')

    # 定义 window_bg 米白色（styles.xml 的 windowBackground/statusBarColor 引用它）。
    if len(sys.argv) >= 3:
        colors_path = sys.argv[2]
        try:
            c = open(colors_path, encoding='utf-8').read()
            if 'name="window_bg"' not in c:
                c = c.replace('</resources>',
                              '    <color name="window_bg">#fffaf9f5</color>\n</resources>')
                open(colors_path, 'w', encoding='utf-8').write(c)
                print('[ok] window_bg color added to colors.xml')
            else:
                print('[skip] window_bg color already present')
        except Exception as e:
            print('[warn] colors.xml window_bg write failed:', e)


if __name__ == '__main__':
    main()
