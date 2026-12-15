# -*- coding: utf-8 -*-
"""v1.1: 动态 KSU 适配 —— 已有 KernelSU 环境则不加载内置 v331 ko，避免版本提示。"""
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SMALI = os.path.join(BASE, 'analysis', 'MainActivity.smali')

s = open(SMALI, encoding='utf-8').read()

# 1) 改日志：加载模块 -> 检测 KSU 环境
old_log = 'const-string v3, "[*] \\u52a0\\u8f7d KernelSU \\u6a21\\u5757...\\n"'
new_log = 'const-string v3, "[*] \\u68c0\\u6d4b KernelSU \\u73af\\u5883\\uff08\\u5df2\\u6709\\u5219\\u4e0d\\u8986\\u76d6\\uff09...\\n"'
assert old_log in s, 'log string not found'
s = s.replace(old_log, new_log, 1)

# 2) 改 insmod 命令为条件执行
old_cmd = r"/data/local/tmp/khleak su -c \'/data/local/tmp/ksud insmod /data/local/tmp/kernelsu_v331.ko allow_shell=1\' 2>&1"
new_cmd = r"/data/local/tmp/khleak su -c \'if [ -d /sys/module/kernelsu ]; then echo KSU_ALREADY_ACTIVE; else /data/local/tmp/ksud insmod /data/local/tmp/kernelsu_v331.ko allow_shell=1; fi\' 2>&1"
assert old_cmd in s, 'insmod command not found'
s = s.replace(old_cmd, new_cmd, 1)

# 3) 改成功提示文案：不再说强制加载
old_done = 'const-string v0, "\\n\\u5b8c\\u6210\\uff01KernelSU \\u7ba1\\u7406\\u5668\\u4f1a\\u663e\\u793a\\u300c\\u5de5\\u4f5c\\u4e2d [\\u8d8a\\u72f1\\u6a21\\u5f0f]\\u300d\\n"'
new_done = 'const-string v0, "\\n\\u5b8c\\u6210\\uff01\\u5df2\\u590d\\u7528\\u8bbe\\u5907\\u73b0\\u6709 KernelSU \\u73af\\u5883\\uff0c\\u4e0d\\u8986\\u76d6\\u5185\\u6838\\u6a21\\u5757\\u7248\\u672c\\n"'
assert old_done in s, 'done string not found'
s = s.replace(old_done, new_done, 1)

open(SMALI, 'w', encoding='utf-8').write(s)
print('v1.1 dynamic KSU patch applied')
