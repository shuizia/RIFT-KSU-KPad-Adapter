# -*- coding: utf-8 -*-
"""
RIFT-KSU -> OS4.0.4 通用适配补丁生成器
==========================================
反编译确认的核心逻辑（com/kpad/root/MainActivity）：
  matchKernel():
    for profile in KERNEL_PROFILES:            # [["6.6.118-...","turner OS4.0.3（当前）"]]
        if kernelRelease.startsWith(profile[0]):
            matchedProfile = profile[1]; break
    if matchedProfile: 显示 ✓ 允许提权
    else: 显示 ✗ 未适配此内核，请勿提权
  startRoot():
    if matchedProfile == null: 直接 return（拒绝提权）

适配策略（字节码级，最稳）：
  把 matchKernel 中 startsWith 之后的 `if-eqz v5,+8`（不匹配就跳过）替换为 2 条 nop。
  效果：无论内核版本如何，第一个 profile 恒匹配 -> matchedProfile 非空 -> 允许提权。
  这样 4.0.3/4.0.4 及任何 6.6.x 内核都能通过检查。

技术依据（为何 khleak/ko 无需改）：
  - libkhleak.so v18 的 slide/task_struct/cred(+0x5e0)/real_cred(+0x5d8)/slab(0x5dc0)
    偏移全部运行时从 kallsyms + kprobe 动态计算，不硬编码 build id。
  - libksu.ko vermagic=6.6.127-4k-... 且 __versions 为空，ksud 运行时 patch vermagic 加载。
  - 提权链：Shizuku(shell) -> khleak root --daemon (CVE-2026-98260 UAF) -> ksud insmod ko。

输出：com.kpad.root.os404.apk（v1 JAR 自签名，包名/签名改变，需卸载原版后安装）
"""
import os, sys, struct, zipfile, hashlib, base64, shutil
sys.stdout.reconfigure(encoding='utf-8', errors='replace')
from cryptography.hazmat.primitives.asymmetric import rsa, padding
from cryptography.hazmat.primitives import hashes, serialization

WORK   = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace'
SRC    = os.path.join(WORK, 'rift-extract', 'com.kpad.root.apk')
OUT    = os.path.join(WORK, 'rift-extract', 'com.kpad.root.os404.apk')
UNPACK = os.path.join(WORK, 'rift-extract', 'apk-patched')
DEX    = os.path.join(UNPACK, 'classes.dex')

# startsWith(...); move-result v5; if-eqz v5,+8 —— 精确定位 if-eqz 并 nop 掉
SEQ = bytes.fromhex('6e2032016500' '0a05' '38050800')
IF_EQZ = bytes.fromhex('38050800')
NOP2   = bytes.fromhex('00000000')

def patch_dex():
    d=bytearray(open(DEX,'rb').read())
    idx=d.find(SEQ)
    if idx<0:
        print('  ERROR: target bytecode sequence not found');sys.exit(2)
    # if-eqz 位于 SEQ 末尾 4 字节
    pos=idx+len(SEQ)-4
    assert bytes(d[pos:pos+4])==IF_EQZ
    d[pos:pos+4]=NOP2
    print('  patched if-eqz -> nop @ code offset 0x%x' % pos)

    # 重算 DEX header
    import zlib
    d[0x0c:0x20]=b'\x00'*20
    sha1=hashlib.sha1(bytes(d[0x20:])).digest()
    d[0x0c:0x20]=sha1
    adler=zlib.adler32(bytes(d[0x0c:]))&0xffffffff
    struct.pack_into('<I',d,0x08,adler)
    open(DEX,'wb').write(d)
    print('  sha1=%s adler=%08x' % (sha1.hex()[:16],adler))
    return True

def repack():
    if os.path.exists(UNPACK):shutil.rmtree(UNPACK)
    os.makedirs(UNPACK)
    with zipfile.ZipFile(SRC) as z:z.extractall(UNPACK)
    print('  extracted, patching dex...')
    patch_dex()
    tmp=OUT+'.unsigned'
    with zipfile.ZipFile(SRC,'r') as zin, zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            nm=item.filename
            if nm.startswith('META-INF/') and (nm.endswith('.SF') or nm.endswith('.RSA') or nm.endswith('MANIFEST.MF')):
                continue
            if nm=='classes.dex':
                zout.writestr('classes.dex',open(DEX,'rb').read())
            else:
                zout.writestr(item,zin.read(nm))
    print('  unsigned:',os.path.getsize(tmp))
    return tmp

def build_selfsigned_cert(key):
    from datetime import datetime,timezone,timedelta
    from cryptography import x509
    from cryptography.x509.oid import NameOID
    n=x509.Name([x509.NameAttribute(NameOID.COMMON_NAME,u'RIFT-KSU-404')])
    c=(x509.CertificateBuilder().subject_name(n).issuer_name(n)
       .public_key(key.public_key()).serial_number(x509.random_serial_number())
       .not_valid_before(datetime.now(timezone.utc)-timedelta(days=1))
       .not_valid_after(datetime.now(timezone.utc)+timedelta(days=36500))
       .sign(key,hashes.SHA256()))
    return c.public_bytes(serialization.Encoding.DER)

def build_pkcs7(sig,cert_der):
    def dl(n):
        if n<128:return bytes([n])
        b=n.to_bytes((n.bit_length()+7)//8,'big');return bytes([0x80|len(b)])+b
    def tlv(t,c):return bytes([t])+dl(len(c))+c
    def oid(s):
        ps=[int(x) for x in s.split('.')];b=bytes([ps[0]*40+ps[1]])
        for p in ps[2:]:
            if p<128:b+=bytes([p])
            else:
                tmp=[]
                while p:tmp.insert(0,p&0x7f);p>>=7
                b+=bytes([x|0x80 for x in tmp[:-1]]+[tmp[-1]])
        return tlv(0x06,b)
    oid_data=oid('1.2.840.113549.1.7.1');oid_signed=oid('1.2.840.113549.1.7.2')
    oid_sha=oid('2.16.840.1.101.3.4.2.1');oid_rsa=oid('1.2.840.113549.1.1.1')
    alg_sha=tlv(0x30,oid_sha+tlv(0x05,b''))
    si=tlv(0x30,tlv(0x02,b'\x01')+tlv(0x30,alg_sha)+tlv(0x04,sig))
    sd=tlv(0x30,tlv(0x02,b'\x01')+tlv(0x31,alg_sha)+tlv(0x30,oid_data+tlv(0x05,b''))
          +tlv(0x31,cert_der)+tlv(0x31,si))
    return tlv(0x30,oid_signed+sd)

def sign_v1(unsigned):
    key=rsa.generate_private_key(public_exponent=65537,key_size=2048)
    mf=['Manifest-Version: 1.0\r\n','Created-By: RIFT-KSU-Adapter\r\n','\r\n']
    sf_head='Signature-Version: 1.0\r\nCreated-By: RIFT-KSU-Adapter\r\n'
    entries=[]
    with zipfile.ZipFile(unsigned) as z:
        for n in [x for x in z.namelist() if not x.startswith('META-INF/')]:
            dig=base64.b64encode(hashlib.sha256(z.read(n)).digest()).decode()
            mf.append('Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,dig))
            entries.append((n,dig))
    mf_b=''.join(mf).encode()
    mf_dig=base64.b64encode(hashlib.sha256(mf_b).digest()).decode()
    sf_extra=''
    for n,dig in entries:
        block=('Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,dig)).encode()
        sd=base64.b64encode(hashlib.sha256(block).digest()).decode()
        sf_extra+='Name: %s\r\nSHA-256-Digest: %s\r\n\r\n'%(n,sd)
    sf=(sf_head+'SHA-256-Digest-Manifest: %s\r\n\r\n'%mf_dig+sf_extra).encode()
    sig=key.sign(sf,padding.PKCS1v15(),hashes.SHA256())
    pkcs7=build_pkcs7(sig,build_selfsigned_cert(key))
    with zipfile.ZipFile(unsigned,'r') as zin, zipfile.ZipFile(OUT,'w',zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():zout.writestr(item,zin.read(item.filename))
        zout.writestr('META-INF/MANIFEST.MF',mf_b)
        zout.writestr('META-INF/CERT.SF',sf)
        zout.writestr('META-INF/CERT.RSA',pkcs7)
    print('  signed ->',OUT,os.path.getsize(OUT))

if __name__=='__main__':
    print('[1/2] patch DEX + repack');unsigned=repack()
    print('[2/2] sign v1');sign_v1(unsigned)
    print('DONE')
