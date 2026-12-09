#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
KeepAliveService 前台服务通知补丁（2026-12-10）：
问题：通知 contentIntent 指向 MainActivity 且带 FLAG_ACTIVITY_NEW_TASK(0x24000000)，
      用户下拉通知点一下就把 MainActivity 单独提到前台 → 没点「进入酒馆」却进了酒馆 / 黑屏竞态。
修复：
  1) 通知点击目标改为 HomeActivity（首页），点通知=回首页，绝不直接进酒馆。
  2) 去掉 NEW_TASK|RESET_TASK_IF_NEEDED flag（0x24000000 → 0），避免新建/重置 task。
幂等：重复运行安全。
用法: python3 patch_keepalive.py <KeepAliveService.smali>
"""
import sys

p = sys.argv[1]
s = open(p, encoding='utf-8').read()
changed = False

# 1) 通知 Intent 目标：MainActivity -> HomeActivity
old_cls = 'const-class v1, Lcom/sillytavern/mobile/MainActivity;'
new_cls = 'const-class v1, Lcom/sillytavern/mobile/HomeActivity;'
if old_cls in s:
    s = s.replace(old_cls, new_cls, 1)
    changed = True
    print('[ok] keepalive notification target -> HomeActivity')

# 2) 去掉 NEW_TASK|RESET_TASK_IF_NEEDED，避免点通知新建独立 task
old_flag = 'const/high16 v1, 0x24000000'
new_flag = 'const/4 v1, 0x0'
if old_flag in s:
    s = s.replace(old_flag, new_flag, 1)
    changed = True
    print('[ok] keepalive notification NEW_TASK flag removed')

if changed:
    open(p, 'w', encoding='utf-8').write(s)
    print('[ok] KeepAliveService patched:', p)
else:
    print('[skip] KeepAliveService already patched or anchor not found')
