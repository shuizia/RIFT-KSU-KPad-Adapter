# -*- coding: utf-8 -*-
"""删除 Root 方案里除 KernelSU 之外的胶囊：KernelSU Next / SukiSU Ultra / 7kimisu 及其所在 row/space。"""
p=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\smali-project\smali\com\kpad\root\MainActivity.smali'
s=open(p,encoding='utf-8').read()

# 块1：KernelSU 之后到第一行 addView 之前（hspace + KernelSU Next）
block1='''    .line 152
    invoke-direct {v0, v8}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/kpad/root/MainActivity;->hspace(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v10, "KernelSU Next"

    .line 153
    invoke-direct {v0, v10, v5, v12}, Lcom/kpad/root/MainActivity;->gridBtn(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

'''
assert block1 in s, 'block1 not found'
s=s.replace(block1,'',1)

# 块2：第一行 addView 之后到描述文字之前的 space + 第二整行（SukiSU/7kimisu）
start_marker='''    .line 154
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
'''
end_marker='''    const-string v9, "KernelSU v3.3.1: \\u5b98\\u65b9\\u7248\\uff0c\\u517c\\u5bb9\\u6027\\u6700\\u597d"
'''
si=s.index(start_marker)
ei=s.index(end_marker, si)
# 保留 start_marker（第一行addView），删除中间到 end_marker 之前
s=s[:si+len(start_marker)]+'\n'+s[ei:]

open(p,'w',encoding='utf-8').write(s)
print('capsules removed')
