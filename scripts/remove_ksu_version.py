# -*- coding: utf-8 -*-
"""去掉 KernelSU 版本限制显示：改为任意版本通用文案。"""
p=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\smali-project\smali\com\kpad\root\MainActivity.smali'
s=open(p,encoding='utf-8').read()

# 1) 描述文字
old1='const-string v9, "KernelSU v3.3.1: \\u5b98\\u65b9\\u7248\\uff0c\\u517c\\u5bb9\\u6027\\u6700\\u597d"'
new1='const-string v9, "KernelSU: \\u4e0d\\u9650\\u7248\\u672c\\uff0c\\u4efb\\u610f\\u7248\\u672c\\u5747\\u53ef"'
assert old1 in s, 'desc not found'
s=s.replace(old1,new1,1)

# 2) tvKsu 写死版本
old2='const-string v1, "v3.3.1"'
new2='const-string v1, "\\u4efb\\u610f\\u7248\\u672c"'
assert old2 in s, 'tvKsu not found'
s=s.replace(old2,new2,1)

open(p,'w',encoding='utf-8').write(s)
print('ksu version limit removed')
