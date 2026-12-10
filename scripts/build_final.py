# -*- coding: utf-8 -*-
"""最终版：RIFT-KSU 4.0.3/4.0.4 通用适配
改动：
 1) matchKernel: if-eqz v5,+8 -> nop（内核检查恒通过，兼容 6.6.x 全系）
 2) 显示标签: "turner OS4.0.3（当前）" -> "turner OS4.x.x（当前）"（等长4.0.3->4.x.x）
输出已签名、resources.arsc 对齐的 APK。
"""
import os, sys, struct, zipfile, shutil, hashlib, zlib, base64
sys.stdout.reconfigure(encoding='utf-8',errors='replace')
from cryptography.hazmat.primitives.asymmetric import rsa
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.serialization import pkcs7
from cryptography import x509
from cryptography.x509.oid import NameOID
from datetime import datetime, timezone, timedelta

WORK=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace'
SRC=os.path.join(WORK,'rift-extract','com.kpad.root.apk')
FINAL=os.path.join(WORK,'rift-extract','RIFT-KSU-4.0.3-4.0.4-universal.apk')

SEQ=bytes.fromhex('6e2032016500'+'0a05'+'38050800')
IF_EQZ=bytes.fromhex('38050800'); NOP2=bytes.fromhex('00000000')

def patch_dex(raw):
    d=bytearray(raw)
    # 1) nop 内核检查
    idx=d.find(SEQ)
    assert idx>=0,'target bytecode not found'
    pos=idx+len(SEQ)-4
    assert bytes(d[pos:pos+4])==IF_EQZ
    d[pos:pos+4]=NOP2
    print('  [1] if-eqz -> nop @0x%x'%pos)
    # 2) 等长标签 4.0.3 -> 4.x.x
    needle=b'turner OS4.0.3'
    j=d.find(needle)
    if j>=0:
        d[j+len('turner OS4.') : j+len('turner OS4.0.3')]=b'x.x'
        print('  [2] label -> OS4.x.x @0x%x'%j)
    else:
        print('  [2] label not found (skip)')
    # 重算 header
    d[0x0c:0x20]=b'\x00'*20
    sha1=hashlib.sha1(bytes(d[0x20:])).digest()
    d[0x0c:0x20]=sha1
    adler=zlib.adler32(bytes(d[0x0c:]))&0xffffffff
    struct.pack_into('<I',d,0x08,adler)
    return bytes(d)

def make_unsigned():
    tmp=FINAL+'.unsigned'
    with zipfile.ZipFile(SRC,'r') as zin, zipfile.ZipFile(tmp,'w') as zout:
        for item in zin.infolist():
            nm=item.filename
            if nm in ('META-INF/MANIFEST.MF','META-INF/CERT.SF','META-INF/CERT.RSA',
                      'META-INF/KPAD.SF','META-INF/KPAD.RSA'):
                continue
            zi=zipfile.ZipInfo(nm,date_time=item.date_time)
            zi.compress_type=item.compress_type
            zi.external_attr=item.external_attr
            zi.create_system=item.create_system
            if item.filename=='resources.arsc':
                base=zout.fp.tell()+30+len(item.filename)
                for P in range(0,8):
                    ex=b'\x35\xd9'+P.to_bytes(2,'little')+b'\x00'*P
                    if (base+len(ex))%4==0: zi.extra=ex;break
            if item.filename=='classes.dex':
                continue  # 最后写补丁版
            zout.writestr(zi,zin.read(item.filename))
        # 追加补丁 dex（顺序与原位置不同无妨，ART 按名字找）
        dex=patch_dex(zipfile.ZipFile(SRC).read('classes.dex'))
        zdi=zipfile.ZipInfo('classes.dex',date_time=(2026,12,10,12,0,0))
        zdi.compress_type=zipfile.ZIP_DEFLATED
        zout.writestr(zdi,dex)
    return tmp

def sign(unsigned):
    key=rsa.generate_private_key(public_exponent=65537,key_size=2048)
    name=x509.Name([x509.NameAttribute(NameOID.COMMON_NAME,u'RIFT-KSU')])
    cert=(x509.CertificateBuilder().subject_name(name).issuer_name(name)
          .public_key(key.public_key()).serial_number(x509.random_serial_number())
          .not_valid_before(datetime.now(timezone.utc)-timedelta(days=1))
          .not_valid_after(datetime.now(timezone.utc)+timedelta(days=36500))
          .sign(key,hashes.SHA256()))
    mf=['Manifest-Version: 1.0\r\n','Created-By: RIFT-KSU-Adapter\r\n','\r\n']
    entries=[]
    with zipfile.ZipFile(unsigned) as z:
        for n in [x for x in z.namelist() if not x.startswith('META-INF/')]:
            dig=base64.b64encode(hashlib.sha256(z.read(n)).digest()).decode()
            mf.append('Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,dig));entries.append((n,dig))
    mf_b=''.join(mf).encode()
    mf_dig=base64.b64encode(hashlib.sha256(mf_b).digest()).decode()
    sf_extra=''
    for n,dig in entries:
        block=('Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,dig)).encode()
        sd=base64.b64encode(hashlib.sha256(block).digest()).decode()
        sf_extra+='Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,sd)
    sf=('Signature-Version: 1.0\r\nCreated-By: RIFT-KSU-Adapter\r\n'
        'SHA-256-Digest-Manifest: %s\r\n\r\n'%mf_dig+sf_extra).encode()
    p7=(pkcs7.PKCS7SignatureBuilder().set_data(sf).add_signer(cert,key,hashes.SHA256())
        .sign(serialization.Encoding.DER,[pkcs7.PKCS7Options.DetachedSignature,pkcs7.PKCS7Options.NoAttributes]))
    with zipfile.ZipFile(unsigned,'r') as zin, zipfile.ZipFile(FINAL,'w') as zout:
        for item in zin.infolist():
            zi=zipfile.ZipInfo(item.filename,date_time=item.date_time)
            zi.compress_type=item.compress_type;zi.external_attr=item.external_attr;zi.create_system=item.create_system
            zi.extra=item.extra  # 保留 resources.arsc 的对齐 extra
            zout.writestr(zi,zin.read(item.filename))
        for nm,data in [('META-INF/MANIFEST.MF',mf_b),('META-INF/CERT.SF',sf),('META-INF/CERT.RSA',p7)]:
            zi=zipfile.ZipInfo(nm,date_time=(2026,12,10,12,0,0));zi.compress_type=zipfile.ZIP_STORED
            zout.writestr(zi,data)
    print('FINAL:',FINAL,os.path.getsize(FINAL))

if __name__=='__main__':
    print('[1] build unsigned');u=make_unsigned()
    print('[2] sign');sign(u)
    print('DONE')
