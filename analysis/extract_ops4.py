# -*- coding: utf-8 -*-
"""修正版：ZipExtFile 不支持可靠 seek，改为顺序读取 payload 前 N 字节，再按 data_offset 索引。
InstallOperation.data_offset (field 2) 相对 data section 起点。"""
import zipfile, struct, gzip, lzma, bz2, os, sys, zlib
import zstandard as zstd

OTA = r'D:\迅雷下载\turner-ota_full-OS4.0.4.0.XAOCNXM-user-17.0-8daf83f369.zip'
OUT = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\ota\extracted'
os.makedirs(OUT, exist_ok=True)

def rv(d, p):
    r = 0; s = 0
    while p < len(d):
        b = d[p]; p += 1
        r |= (b & 0x7f) << s
        if not b & 0x80: return r, p
        s += 7
    return r, p

def fields(buf):
    pos = 0
    while pos < len(buf):
        try: key, pos = rv(buf, pos)
        except IndexError: break
        fn, wt = key >> 3, key & 7
        if wt == 0:
            v, pos = rv(buf, pos); yield fn, wt, v
        elif wt == 2:
            ln, pos = rv(buf, pos); yield fn, wt, buf[pos:pos+ln]; pos += ln
        elif wt == 5: yield fn, wt, buf[pos:pos+4]; pos += 4
        elif wt == 1: yield fn, wt, buf[pos:pos+8]; pos += 8
        else: break

def parse_extents(v):
    out = []
    for fn, wt, x in fields(v):
        if fn == 1 and wt == 0: out.append([x, 0])
        elif fn == 2 and wt == 0 and out: out[-1][1] = x
    return out

def parse_op(v):
    typ = off = length = 0; dst = []
    for fn, wt, x in fields(v):
        if fn == 1 and wt == 0: typ = x
        elif fn == 2 and wt == 0: off = x
        elif fn == 3 and wt == 0: length = x
        elif fn == 6 and wt == 2: dst = parse_extents(x)
    return dict(type=typ, off=off, length=length, dst=dst)

with zipfile.ZipFile(OTA) as z:
    with z.open('payload.bin') as f:
        HEAD = f.read(2 * 1024 * 1024)

msize = struct.unpack('>Q', HEAD[12:20])[0]
msig  = struct.unpack('>I', HEAD[20:24])[0]
manifest = HEAD[24:24+msize]
block = 4096
for fn, wt, v in fields(manifest):
    if fn == 3 and wt == 0: block = v
data_start = 24 + msize + msig
data_start = ((data_start + block - 1) // block) * block
print('data_start=%d block=%d' % (data_start, block), flush=True)

parts = {}
for fn, wt, pb in fields(manifest):
    if fn != 13 or wt != 2: continue
    name = None; size = 0; ops = []
    for a, w, x in fields(pb):
        if a == 1 and w == 2: name = x.decode('utf-8', 'replace')
        elif a == 3 and w == 2:
            for b, ww, y in fields(x):
                if b == 1 and ww == 0: size = y
        elif a == 8 and w == 2: ops.append(parse_op(x))
    if name: parts[name] = dict(size=size, ops=ops)

targets = sys.argv[1:] or ['boot']
# 计算需要顺序读取的最大 data section 字节数
need = 0
for t in targets:
    p = parts.get(t)
    if p:
        need = max(need, max((op['off']+op['length'] for op in p['ops']), default=0))
print('need data bytes=%d (%.1f MB), reading sequentially...' % (need, need/1048576), flush=True)

with zipfile.ZipFile(OTA) as z:
    with z.open('payload.bin') as f:
        # 顺序跳过 header+manifest+padding
        skipped = 0
        while skipped < data_start:
            b = f.read(min(1024*1024, data_start - skipped))
            if not b: break
            skipped += len(b)
        DATA = f.read(need)

print('DATA len=%d' % len(DATA), flush=True)
dctx = zstd.ZstdDecompressor()

for t in targets:
    p = parts.get(t)
    if not p:
        print('MISSING', t); continue
    print('\n=== %s size=%d ops=%d ===' % (t, p['size'], len(p['ops'])), flush=True)
    img = bytearray(p['size']); stats = {}
    for op in p['ops']:
        chunk = DATA[op['off']:op['off']+op['length']]
        dec = None; how = 'raw'
        for nm, fn in [('zstd', lambda c: dctx.decompress(c, max_output_size=128*1024*1024)),
                       ('gzip', lambda c: gzip.decompress(c)),
                       ('xz', lambda c: lzma.decompress(c)),
                       ('bz2', lambda c: bz2.decompress(c)),
                       ('zlib', lambda c: zlib.decompress(c))]:
            try: dec = fn(chunk); how = nm; break
            except Exception: pass
        if dec is None: dec = chunk
        stats[how] = stats.get(how, 0) + 1
        if how == 'raw' and op['type'] in (8,):
            print('   RAW magic=%s off=%d len=%d' % (chunk[:8].hex(), op['off'], op['length']), flush=True)
        for sb, nb in op['dst']:
            pos = sb * block
            end = min(pos + len(dec), len(img))
            img[pos:end] = dec[:end-pos]
    print('   stats:', stats, flush=True)
    out = os.path.join(OUT, t + '.img')
    with open(out, 'wb') as g: g.write(bytes(img))
    data = bytes(img)
    print('   WROTE %s (%d bytes) magic=%s' % (out, len(img), data[:16].hex()), flush=True)
    for needle in (b'ANDROID!', b'KSU', b'Linux version', b'uname'):
        i = data.find(needle)
        if i >= 0: print('   FOUND %-12s @ %d' % (needle.decode('latin1'), i), flush=True)
print('DONE', flush=True)
