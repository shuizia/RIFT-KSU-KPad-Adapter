# -*- coding: utf-8 -*-
"""提取 RIFT-KSU 三个 native 二进制的关键字符串：
 vermagic / 内核符号 / CVE 相关 / 版本信息。"""
import re, os

BASE = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\apk-unpacked\lib\arm64-v8a'
files = ['libksu.ko', 'libkhleak.so', 'libksud.so']

KEYS = [
    'vermagic', '6.6', '6.1', '5.10', 'SMP', 'PREEMPT', 'aarch64', 'Android',
    'GPL', 'KernelSU', 'ksu', 'khleak', 'CVE', '98260', 'kallsyms',
    'kallsyms_lookup_name', 'kallsyms_on_each_symbol', 'do_syscall', 'setuid',
    'cred', 'commit_creds', 'prepare_kernel_cred', 'init_cred', 'init_task',
    'selinux', 'selinux_state', 'override', 'security', 'capable', 'cred',
    'vmap', 'vmalloc', 'module', 'insmod', 'request_module', '9965', 'module_alloc',
    'copy_from_user', 'bpf', 'seccomp', 'read_kcore', '/proc/kcore', 'kcore',
    'offset', 'kver', 'uname', 'kernel_version', 'OS4', '4.0.3', '4.0.4',
    'turner', 'MT6991', 'mt6991', 'gki', 'android15', 'susfs', 'v331',
]

for fname in files:
    p = __import__('os').path.join(BASE, fname)
    d = open(p, 'rb').read()
    print('\n' + '='*60)
    print(fname, len(d), 'bytes')
    print('='*60)
    # ASCII strings
    ss = re.findall(rb'[ -~]{4,}', d)
    seen = set()
    for s in ss:
        t = s.decode('ascii', 'ignore')
        if t in seen: continue
        low = t.lower()
        if any(k.lower() in low for k in KEYS):
            seen.add(t)
            print('  ', t[:200])
