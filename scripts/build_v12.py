# -*- coding: utf-8 -*-
"""v1.2 构建：基于 v1.1 APK，把内置 ko 换为 KSU v3.3.2 并改文件名字符串。"""
import os, zipfile, struct, hashlib, zlib

WORK = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace'
RIFT = os.path.join(WORK, 'rift-extract')
BASE = os.path.join(RIFT, 'RIFT-KSU-v1.1-dynamic.apk')
KO = os.path.join(WORK, 'lkm-aarch64-android15-6.6_kernelsu_v332.ko')
DEXSRC = os.path.join(RIFT, 'classes-selector.dex')
OUT = os.path.join(RIFT, 'selector-v12-unsigned.apk')

# 确保 dex 已是 v1.2 字符串版（由 make_v12_ko332.py 改 smali 再 smali assemble 生成）
with zipfile.ZipFile(BASE,'r') as zin, zipfile.ZipFile(OUT,'w') as zout:
    for item in zin.infolist():
        nm=item.filename
        if nm.startswith('META-INF/') and (nm.endswith('.SF') or nm.endswith('.RSA') or nm.endswith('.MF')):
            continue
        zi=zipfile.ZipInfo(nm,date_time=item.date_time)
        zi.compress_type=item.compress_type
        zi.external_attr=item.external_attr
        zi.create_system=item.create_system
        zi.extra=item.extra
        if nm=='resources.arsc':
            base=zout.fp.tell()+30+len(nm)
            for P in range(0,8):
                ex=b'\x35\xd9'+P.to_bytes(2,'little')+b'\x00'*P
                if (base+len(ex))%4==0: zi.extra=ex;break
        if nm=='classes.dex':
            zout.writestr(zi,open(DEXSRC,'rb').read())
        elif nm=='lib/arm64-v8a/libksu.ko':
            zout.writestr(zi,open(KO,'rb').read())
        else:
            zout.writestr(zi,zin.read(nm))
print('WROTE',OUT,os.path.getsize(OUT))
