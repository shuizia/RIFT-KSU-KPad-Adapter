# -*- coding: utf-8 -*-
"""可靠输出：把 MainActivity 全部方法 smali 写入文件。"""
import logging
logging.disable(logging.CRITICAL)

from androguard.misc import AnalyzeDex

dex = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\apk-unpacked\classes.dex'
out = r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\smali_full.txt'

_, d, dx = AnalyzeDex(dex)
lines = []
lines.append('classes with kpad:')
for c in d.get_classes():
    if 'kpad' in c.get_name():
        lines.append('  ' + c.get_name())

lines.append('\nmethods:')
for ma in dx.get_methods():
    m = ma.method
    if 'com/kpad/root/MainActivity' not in str(m.get_class_name()):
        continue
    name = m.get_name(); desc = m.get_descriptor()
    lines.append('\n### %s %s' % (name, desc))
    if not hasattr(m, 'get_code'):
        lines.append('   (external)')
        continue
    code = m.get_code()
    if not code:
        lines.append('   (no code)')
        continue
    try:
        for ins in code.get_bc().get_instructions():
            lines.append('   %s %s' % (ins.get_name(), ins.get_output()))
    except Exception as e:
        lines.append('   ERR %r' % e)

open(out, 'w', encoding='utf-8').write('\n'.join(lines))
print('WROTE', out, len(lines), 'lines')
