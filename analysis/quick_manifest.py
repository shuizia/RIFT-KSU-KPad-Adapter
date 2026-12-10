# -*- coding: utf-8 -*-
"""解析 payload.bin manifest，列出全部分区及其在 payload 中的绝对偏移/长度。"""
import zipfile, struct

OTA = r'D:\迅雷下载\turner-ota_full-OS4.0.4.0.XAOCNXM-user-17.0-8daf83f369.zip'

def rv(d, p):
    r = 0; s = 0
    while p < len(d):
        b = d[p]; p += 1
        r |= (b & 0x7f) << s
        if not b & 0x80:
            return r, p
        s += 7
    return r, p

def fields(buf):
    pos = 0
    while pos < len(buf):
        try:
            key, pos = rv(buf, pos)
        except IndexError:
            break
        fn, wt = key >> 3, key & 7
        if wt == 0:
            v, pos = rv(buf, pos); yield fn, wt, v
        elif wt == 2:
            ln, pos = rv(buf, pos); v = buf[pos:pos+ln]; pos += ln; yield fn, wt, v
        elif wt == 5:
            yield fn, wt, buf[pos:pos+4]; pos += 4
        elif wt == 1:
            yield fn, wt, buf[pos:pos+8]; pos += 8
        else:
            break

with zipfile.ZipFile(OTA) as z:
    with z.open('payload.bin') as f:
        HEAD = f.read(2 * 1024 * 1024)

version = struct.unpack('>Q', HEAD[4:12])[0]
msize   = struct.unpack('>Q', HEAD[12:20])[0]
msig    = struct.unpack('>I', HEAD[20:24])[0]
manifest = HEAD[24:24+msize]
print('version=%d  manifest=%d  sig=%d' % (version, msize, msig))

block_size = 4096
build_info = None
part_msgs = []
for fn, wt, v in fields(manifest):
    if fn == 1 and wt == 2:
        build_info = v
    elif fn == 3 and wt == 0:
        block_size = v
    elif fn == 13 and wt == 2:
        part_msgs.append(v)

if build_info:
    print('--- build_info ---')
    for fn, wt, v in fields(build_info):
        if wt == 2 and isinstance(v, bytes):
            try: v = v.decode('utf-8')
            except: pass
        print('  %d = %r' % (fn, v))

data_start = 24 + msize + msig
data_start = ((data_start + block_size - 1) // block_size) * block_size
print('block_size=%d  data_start=%d' % (block_size, data_start))

rows = []
cursor = data_start
for pb in part_msgs:
    name = None; new_size = 0; new_hash = None
    for fn, wt, v in fields(pb):
        if fn == 1 and wt == 2:
            name = v.decode('utf-8', 'replace')
        elif fn == 7 and wt == 2:
            for a, w, x in fields(v):
                if a == 1 and w == 0:
                    new_size = x
                elif a == 2 and w == 2:
                    new_hash = x.hex()
    if not name:
        continue
    if new_size > 0:
        rows.append((name, cursor, new_size, new_hash))
        cursor += new_size

print('--- %d partitions ---' % len(rows))
for name, off, size, h in rows:
    print('  %-24s offset=%12d  size=%12d  (%.1f MB)' % (name, off, size, size / 1048576))
