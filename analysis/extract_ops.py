# -*- coding: utf-8 -*-
"""正确解析 payload.bin 的 InstallOperation，提取 boot/init_boot 等小分区。"""
import zipfile, struct, gzip, lzma, bz2, os, sys, zlib

def try_zlib_raw(c):
    """尝试 zlib 裸流（wbits=-15）"""
    try:
        return zlib.decompress(c, -15)
    except Exception:
        raise ValueError('not zlib')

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

version = struct.unpack('>Q', HEAD[4:12])[0]
msize   = struct.unpack('>Q', HEAD[12:20])[0]
msig    = struct.unpack('>I', HEAD[20:24])[0]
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

targets = sys.argv[1:] or ['boot', 'init_boot']
for t in targets:
    p = parts.get(t)
    if not p:
        print('MISSING', t); continue
    print('\n=== %s size=%d ops=%d ===' % (t, p['size'], len(p['ops'])), flush=True)
    for op in p['ops'][:6]:
        print('   type=%d off=%d len=%d dst=%s' % (op['type'], op['off'], op['length'], op['dst']), flush=True)

    max_end = max((op['off'] + op['length'] for op in p['ops']), default=0)
    if max_end > 400 * 1024 * 1024:
        print('   SKIP: needs %d bytes payload prefix (>400MB limit)' % max_end, flush=True)
        continue

    with zipfile.ZipFile(OTA) as z:
        with z.open('payload.bin') as f:
            prefix = f.read(data_start + max_end)
    blob = prefix[data_start:data_start + max_end]

    img = bytearray(p['size'])
    for op in p['ops']:
        chunk = blob[op['off']:op['off'] + op['length']]
        dec = None
        for name_, fn in [('gzip', lambda c: gzip.decompress(c)),
                          ('zlib', lambda c: zlib.decompress(c)),
                          ('zlib-raw', lambda c: try_zlib_raw(c)),
                          ('xz',   lambda c: lzma.decompress(c)),
                          ('bz2',  lambda c: bz2.decompress(c))]:
            try:
                dec = fn(chunk); break
            except Exception: pass
        if dec is None:
            dec = chunk
            print('   op off=%d RAW (magic=%s)' % (op['off'], chunk[:8].hex()), flush=True)
        else:
            print('   op off=%d -> %s %d bytes' % (op['off'], name_, len(dec)), flush=True)
        for start_blk, nblk in op['dst']:
            pos = start_blk * block
            img[pos:pos+len(dec)] = dec

    out = os.path.join(OUT, t + '.img')
    with open(out, 'wb') as g: g.write(img)
    print('   WROTE %s (%d bytes) magic=%s' % (out, len(img), bytes(img[:16]).hex()), flush=True)
    data = bytes(img)
    for needle in (b'ANDROID!', b'avb', b'RIFT', b'KernelSU', b'KSU', b'Shizuku', b'adb_keys', b'Magisk'):
        i = data.find(needle)
        if i >= 0: print('   FOUND %-10s @ %d' % (needle.decode('latin1'), i), flush=True)
print('DONE', flush=True)
