# -*- coding: utf-8 -*-
"""v1.2: 把内置 KernelSU ko 从 v3.3.1 升级到 v3.3.2（匹配最新管理器）。"""
import os, shutil, struct, hashlib, zlib

WORK = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace'
UNPACK = os.path.join(WORK, 'rift-extract', 'apk-patched')
KO_SRC = os.path.join(WORK, 'lkm-aarch64-android15-6.6_kernelsu_v332.ko')
SMALI = os.path.join(WORK, 'rift-extract', 'smali-project', 'smali', 'com', 'kpad', 'root', 'MainActivity.smali')

# 1) 替换 APK 解包目录里的 ko
ko_dst = os.path.join(UNPACK, 'lib', 'arm64-v8a', 'libksu.ko')
shutil.copy2(KO_SRC, ko_dst)
print('ko replaced:', os.path.getsize(ko_dst))

# 2) 改 smali 中所有 kernelsu_v331.ko -> kernelsu_v332.ko
s = open(SMALI, encoding='utf-8').read()
cnt = s.count('kernelsu_v331.ko')
s = s.replace('kernelsu_v331.ko', 'kernelsu_v332.ko')
open(SMALI, 'w', encoding='utf-8').write(s)
print('smali strings replaced:', cnt)

# 3) 重算 dex checksum
DEX = os.path.join(UNPACK, 'classes.dex')
if os.path.exists(DEX):
    d=bytearray(open(DEX,'rb').read())
    d[0x0c:0x20]=b'\x00'*20
    sha=hashlib.sha1(bytes(d[0x20:])).digest()
    d[0x0c:0x20]=sha
    adler=zlib.adler32(bytes(d[0x0c:]))&0xffffffff
    struct.pack_into('<I',d,0x08,adler)
    open(DEX,'wb').write(d)
    print('dex checksum refreshed')
