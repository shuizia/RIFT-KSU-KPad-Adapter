# -*- coding: utf-8 -*-
"""把 matchKernel 整体替换为：固定合并标签，无切换，保留内核检查。"""
p=r'C:\Users\Shui\Documents\deepseek-harness\default-workspace\rift-extract\smali-project\smali\com\kpad\root\MainActivity.smali'
s=open(p,encoding='utf-8').read()

start=s.index('.method private matchKernel()V')
end=s.index('.end method', start)+len('.end method')

new='''.method private matchKernel()V
    .locals 4

    # 当前内核
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->kernelRelease:Ljava/lang/String;

    # 4.0.3 / 4.0.4 共用内核前缀
    const-string v1, "6.6.118-android15-8-gf72a02f47f4b"

    const/4 v2, 0x0

    if-eqz v0, :cond_nomatch

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    :cond_nomatch
    if-eqz v2, :cond_unsupported

    # 匹配：绿色固定标签
    const-string v0, "turner OS4.0.3-4.0.4"

    iput-object v0, p0, Lcom/kpad/root/MainActivity;->matchedProfile:Ljava/lang/String;

    iget-object v0, p0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    const-string v2, "\\u2713 turner OS4.0.3-4.0.4"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "#3fb950"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_unsupported
    # 不匹配：红色
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kpad/root/MainActivity;->matchedProfile:Ljava/lang/String;

    iget-object v0, p0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    const-string v2, "\\u2717 \\u5f53\\u524d\\u7248\\u672c\\u4e0d\\u652f\\u6301\\uff08\\u5185\\u6838\\u672a\\u9002\\u914d\\uff09"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "#f85149"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method'''

s=s[:start]+new+s[end:]
open(p,'w',encoding='utf-8').write(s)
print('matchKernel replaced')
