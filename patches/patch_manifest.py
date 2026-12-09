#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Manifest 补丁：
1) HomeActivity 设为 LAUNCHER，MainActivity 保留但去掉 LAUNCHER。
2) 补 REQUEST_IGNORE_BATTERY_OPTIMIZATIONS 权限（请求加入电池白名单必需，否则 SecurityException）。
3) 补 <queries>（targetSdk 37 下 Android 11+ 包可见性限制，
   否则 ACTION_VIEW 打开浏览器 / 电池设置页会被静默拦截 -> ActivityNotFoundException）。
全部幂等：重复运行不会重复添加。
用法: python3 patch_manifest.py <AndroidManifest.xml>
"""
import sys

p = sys.argv[1]
s = open(p, encoding='utf-8').read()

# ---------- 1) HomeActivity 设为 LAUNCHER ----------
if 'com.sillytavern.mobile.HomeActivity' not in s:
    old = '''        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>'''
    new = '''        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:windowSoftInputMode="adjustResize"/>
        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.HomeActivity" android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>'''
    if old in s:
        s = s.replace(old, new, 1)
        print('[ok] HomeActivity set as LAUNCHER')
    else:
        print('[warn] MainActivity activity anchor not found')
else:
    print('[skip] HomeActivity already declared')

# ---------- 2) 电池优化白名单权限 ----------
if 'REQUEST_IGNORE_BATTERY_OPTIMIZATIONS' not in s:
    anchor = '    <uses-permission android:name="android.permission.INTERNET"/>'
    perm = '    <uses-permission android:name="android.permission.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"/>\n'
    if anchor in s:
        s = s.replace(anchor, perm + anchor, 1)
        print('[ok] REQUEST_IGNORE_BATTERY_OPTIMIZATIONS permission added')
    else:
        print('[warn] permission anchor not found')

# ---------- 3) <queries> 包可见性声明 ----------
if '<queries>' not in s:
    queries = '''    <queries>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="http"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="https"/>
        </intent>
        <intent>
            <action android:name="android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"/>
        </intent>
        <intent>
            <action android:name="android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"/>
        </intent>
    </queries>
'''
    marker = '    <application '
    if marker in s:
        s = s.replace(marker, queries + marker, 1)
        print('[ok] <queries> added')
    else:
        print('[warn] <application> anchor not found for queries')

# ---------- 4) 进程隔离：MainActivity 进 :node 独立进程 + 自杀接收器 ----------
# 首页 HomeActivity 留主进程（Launcher），酒馆 MainActivity（Node + WebView）进 :node。
# 切环境/停服务只让 :node 进程自杀，主进程首页全程不动——根治杀主进程导致的
# task 栈恢复 / 闪退 / 前台酒馆。
if 'android:process=":node"' not in s:
    old_ma = '<activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:windowSoftInputMode="adjustResize"/>'
    new_ma = '<activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:process=":node" android:windowSoftInputMode="adjustResize"/>'
    if old_ma in s:
        s = s.replace(old_ma, new_ma, 1)
        print('[ok] MainActivity -> :node process')
    else:
        print('[warn] MainActivity anchor not found for :node')
    # 自杀接收器：声明在 :node 进程，收到 STOP_NODE 广播只杀 :node 自己
    recv = '''        <receiver android:exported="false" android:name="com.sillytavern.mobile.NodeStopReceiver" android:process=":node">
            <intent-filter>
                <action android:name="com.sillytavern.mobile.STOP_NODE"/>
            </intent-filter>
        </receiver>
'''
    anchor = '        <service '
    if anchor in s:
        s = s.replace(anchor, recv + anchor, 1)
        print('[ok] NodeStopReceiver declared in :node')
    else:
        print('[warn] service anchor not found for receiver')
else:
    print('[skip] :node process already declared')

open(p, 'w', encoding='utf-8').write(s)
print('[done] manifest patched')
