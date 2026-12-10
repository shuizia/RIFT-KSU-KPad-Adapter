# -*- coding: utf-8 -*-
"""把 apktool 生成的 classes.dex（含内核选择器）塞回原 APK 壳，输出 unsigned。"""
import os, zipfile

WORK=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract'
BASE=os.path.join(WORK,'RIFT-KSU-4.0.3-4.0.4.apk')  # 已装的基础版（资源正常）
NEWDEX=os.path.join(WORK,'classes-selector.dex')
OUT=os.path.join(WORK,'selector-unsigned.apk')

with zipfile.ZipFile(BASE,'r') as zin, zipfile.ZipFile(OUT,'w') as zout:
    for item in zin.infolist():
        nm=item.filename
        # 排除所有签名相关
        if nm.startswith('META-INF/') and (nm.endswith('.SF') or nm.endswith('.RSA')
             or nm.endswith('.MF') or nm.endswith('.SF')):
            continue
        if nm in ('META-INF/MANIFEST.MF','META-INF/CERT.SF','META-INF/CERT.RSA',
                  'META-INF/KPAD.SF','META-INF/KPAD.RSA'):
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
            zout.writestr(zi,open(NEWDEX,'rb').read())
        else:
            zout.writestr(zi,zin.read(nm))
print('WROTE',OUT,os.path.getsize(OUT))
