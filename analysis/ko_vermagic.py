# -*- coding: utf-8 -*-
"""解析 libksu.ko 的 ELF sections，提取 .modinfo (vermagic) 和符号依赖。"""
import struct, sys
sys.stdout.reconfigure(encoding='utf-8', errors='replace')

KO = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\apk-unpacked\lib\arm64-v8a\libksu.ko'
d = open(KO, 'rb').read()
assert d[:4] == b'\x7fELF'
# ELF64 little endian
e_shoff = struct.unpack_from('<Q', d, 0x28)[0]
e_shentsize = struct.unpack_from('<H', d, 0x3a)[0]
e_shnum = struct.unpack_from('<H', d, 0x3c)[0]
e_shstrndx = struct.unpack_from('<H', d, 0x3e)[0]
print('ELF64 shoff=0x%x shentsize=%d shnum=%d shstrndx=%d' % (e_shoff, e_shentsize, e_shnum, e_shstrndx))

def shdr(i):
    o = e_shoff + i*e_shentsize
    name = struct.unpack_from('<I', d, o+0x00)[0]
    typ  = struct.unpack_from('<I', d, o+0x04)[0]
    off  = struct.unpack_from('<Q', d, o+0x18)[0]
    size = struct.unpack_from('<Q', d, o+0x20)[0]
    return name, typ, off, size

_, _, shstr_off, shstr_size = shdr(e_shstrndx)
shstr = d[shstr_off:shstr_off+shstr_size]
def sname(n):
    end = shstr.find(b'\0', n)
    return shstr[n:end].decode('ascii','replace')

sections = {}
for i in range(e_shnum):
    nm, typ, off, size = shdr(i)
    sections[sname(nm)] = (off, size, typ)

print('\n--- key sections ---')
for k in ['.modinfo','__versions','.gnu.linkonce.this_module','.symtab','.strtab']:
    if k in sections:
        off, size, typ = sections[k]
        print('%s off=0x%x size=%d' % (k, off, size))

if '.modinfo' in sections:
    off, size, _ = sections['.modinfo']
    mi = d[off:off+size]
    print('\n--- .modinfo ---')
    for s in mi.split(b'\0'):
        if s: print('  ', s.decode('utf-8','replace'))

# 提取 __versions 里的 symbol CRC 名称
if '__versions' in sections:
    off, size, _ = sections['__versions']
    vs = d[off:off+size]
    print('\n--- __versions (first 40 symbols) ---')
    cnt=0
    for i in range(0, len(vs), 24):
        if i+24 > len(vs): break
        crc=struct.unpack_from('<Q', vs, i)[0]
        nm=vs[i+8:i+24].split(b'\0')[0].decode('ascii','replace')
        print('  %016x %s' % (crc, nm))
        cnt+=1
        if cnt>=40: break
