#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
把原生首页 HomeActivity 设为启动入口（LAUNCHER），MainActivity 保留但去掉 LAUNCHER。
幂等：重复运行不会重复添加。
用法: python3 patch_manifest.py <AndroidManifest.xml>
"""
import sys

p = sys.argv[1]
s = open(p, encoding='utf-8').read()

if 'com.sillytavern.mobile.HomeActivity' in s:
    print('[skip] HomeActivity already declared')
    sys.exit(0)

# 原 MainActivity 的 activity 节点（含 LAUNCHER intent-filter）
old = '''        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>'''

# 新：MainActivity 去掉 intent-filter；新增 HomeActivity 作为 LAUNCHER
new = '''        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.MainActivity" android:windowSoftInputMode="adjustResize"/>
        <activity android:configChanges="keyboardHidden|orientation|screenSize" android:exported="true" android:name="com.sillytavern.mobile.HomeActivity" android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>'''

if old in s:
    s = s.replace(old, new, 1)
    open(p, 'w', encoding='utf-8').write(s)
    print('[ok] HomeActivity set as LAUNCHER')
else:
    print('[warn] MainActivity activity anchor not found (already patched or format changed)')
