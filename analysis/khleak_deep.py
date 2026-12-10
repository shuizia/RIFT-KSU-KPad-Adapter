# -*- coding: utf-8 -*-
"""深挖 libkhleak.so：提取所有符号名、内核符号引用、可能的偏移表、以及构建信息。"""
import re

p = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\apk-unpacked\lib\arm64-v8a\libkhleak.so'
d = open(p, 'rb').read()

def dump_strings(data, label, filt=None):
    ss = re.findall(rb'[ -~]{3,}', data)
    out = []
    seen = set()
    for s in ss:
        t = s.decode('ascii', 'ignore')
        if t in seen: continue
        seen.add(t)
        if filt is None or filt(t):
            out.append(t)
    print('\n===== %s (%d) =====' % (label, len(out)))
    for t in out:
        print(' ', t)
    return out

# 所有非 C++/scudo 的"干净"符号
def clean(t):
    if '_ZN' in t or 'scudo' in t.lower() or t.startswith('_Z'):
        return False
    if len(t) > 120:
        return False
    return True

ss = dump_strings(d, 'clean strings', clean)

# 专门找内核符号名和路径
kw = ['kallsyms','cred','cred_kva','selinux','init_task','init_cred','real_cred',
      'prepare_kernel','commit_creds','task_struct','offset','symbol','lookup',
      'uname','release','version','6.6','android15','gki','kver','/proc','/sys',
      'khleak','CVE','98260','root','daemon','diag','g_','plant','leak','fake',
      'module','syscall','sys_call','__NR','prctl','bpf','seccomp','filp','open']
sel = [t for t in ss if any(k.lower() in t.lower() for k in kw)]
dump_strings(b'\n'.join(x.encode() for x in sel), 'filtered', lambda t: True)
