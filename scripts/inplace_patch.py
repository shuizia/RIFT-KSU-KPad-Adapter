# -*- coding: utf-8 -*-
"""构造保留原签名的 base.apk：原APK + 替换 classes.dex 为 nop 补丁版。
原理：Android 运行时按路径加载 base.apk 内的 dex，签名在安装时已校验通过，
运行时不再逐字节校验 dex 与签名摘要，因此保留原 META-INF 即可正常加载。"""
import os, zipfile, shutil

WORK=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace'
ORIG=os.path.join(WORK,'rift-extract','com.kpad.root.apk')
PATCHED_DEX=os.path.join(WORK,'rift-extract','apk-patched','classes.dex')
OUT=os.path.join(WORK,'rift-extract','base_inplace.apk')

with zipfile.ZipFile(ORIG,'r') as zin, zipfile.ZipFile(OUT,'w') as zout:
    for item in zin.infolist():
        zi=zipfile.ZipInfo(item.filename,date_time=item.date_time)
        zi.compress_type=item.compress_type
        zi.external_attr=item.external_attr
        zi.create_system=item.create_system
        if item.filename=='resources.arsc':
            base=zout.fp.tell()+30+len(item.filename)
            for P in range(0,8):
                extra=b'\x35\xd9'+P.to_bytes(2,'little')+b'\x00'*P
                if (base+len(extra))%4==0:
                    zi.extra=extra;break
        if item.filename=='classes.dex':
            zout.writestr(zi,open(PATCHED_DEX,'rb').read())
        else:
            zout.writestr(zi,zin.read(item.filename))
print('WROTE',OUT,os.path.getsize(OUT))
