# -*- coding: utf-8 -*-
"""在 classes.dex 中定位 'turner OS4.0.3' 的 MUTF-8 字符串，分析并生成 4.0.4 补丁版本。
DEX string_data 用 uleb128 长度前缀。修改需保持长度或重建 string_ids 偏移。"""
import struct, sys
sys.stdout.reconfigure(encoding='utf-8', errors='replace')

DEX = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\apk-unpacked\classes.dex'
d = bytearray(open(DEX, 'rb').read())

def uleb(buf, p):
    r = 0; s = 0
    while True:
        b = buf[p]; p += 1
        r |= (b & 0x7f) << s
        if not b & 0x80: break
        s += 7
    return r, p

# 解析 header
string_ids_size = struct.unpack_from('<I', d, 0x38)[0]
string_ids_off  = struct.unpack_from('<I', d, 0x3c)[0]
print('string_ids: size=%d off=0x%x' % (string_ids_size, string_ids_off))

target = b'turner OS4.0.3'
found = []
for i in range(string_ids_size):
    off = struct.unpack_from('<I', d, string_ids_off + i*4)[0]
    ln, p = uleb(d, off)
    s = bytes(d[p:p+ln])
    if b'OS4' in s or b'turner' in s or b'khleak root' in s or b'getprop' in s:
        found.append((i, off, ln, s))

for i, off, ln, s in found:
    print('  id=%d str_off=0x%x len=%d : %r' % (i, off, ln, s.decode('utf-8','replace')))

# 精确匹配
for i, off, ln, s in found:
    if s == target:
        p = off
        l2, q = uleb(d, off)
        print('\nEXACT MATCH: string_id=%d data_off=0x%x' % (i, off))
        print('  uleb len bytes:', d[off:q].hex(), 'string bytes:', d[q:q+ln].hex())
