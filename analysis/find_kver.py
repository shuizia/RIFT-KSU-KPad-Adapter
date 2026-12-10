# -*- coding: utf-8 -*-
"""从 4.0.4 卡刷包 payload.bin 中搜索明文内核版本字符串和 build 指纹。"""
import zipfile, re

OTA = r'D:\迅雷下载\turner-ota_full-OS4.0.4.0.XAOCNXM-user-17.0-8daf83f369.zip'

pats = [
    rb'Linux version [ -~]{10,160}',
    rb'6\.6\.[0-9]+-android[0-9]+-[0-9a-z\-]+',
    rb'OS4\.0\.4[ -~]{0,60}',
    rb'XAOCNXM[ -~]{0,80}',
]

with zipfile.ZipFile(OTA) as z:
    print('--- payload_properties.txt ---')
    print(z.read('payload_properties.txt').decode('utf-8','replace'))
    print('\n--- care_map.pb / apex_info.pb 明文串 ---')
    for n in ['care_map.pb','apex_info.pb']:
        d = z.read(n)
        for s in re.findall(rb'[ -~]{6,}', d):
            t = s.decode('ascii','ignore')
            if 'system' in t.lower() or 'vendor' in t.lower() or 'product' in t.lower():
                print(n, t[:120])

    print('\n--- 搜索 payload.bin 明文内核/版本字符串 ---')
    f = z.open('payload.bin')
    found = {}
    CH = 8*1024*1024
    tail = b''
    total = 0
    while True:
        b = f.read(CH)
        if not b: break
        buf = tail + b
        for pi, pat in enumerate(pats):
            for m in re.finditer(pat, buf):
                s = m.group().decode('ascii','ignore')
                if s not in found:
                    found[s] = total - len(tail) + m.start()
        tail = buf[-256:]
        total += len(b)
    for s, off in sorted(found.items(), key=lambda x: x[1]):
        print('  @%d: %s' % (off, s))
