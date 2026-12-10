.class public Lcom/kpad/root/KernelSelector;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Lcom/kpad/root/MainActivity;

.field private popup:Landroid/widget/PopupWindow;


# direct methods
.method public constructor <init>(Lcom/kpad/root/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    return-void
.end method

# 添加一个可点击的列表项
.method private addItem(Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 5

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v1, 0x14

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41800000

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    # 判断是否为列表项点击（带 Integer tag）
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_show_menu

    # ===== 列表项点击：读取选择值 =====
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    # 保存到 SharedPreferences
    const-string v1, "rift_kernel_pref"

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    invoke-virtual {v3, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "sel"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    # 刷新显示
    iget-object v1, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    invoke-static {v1}, Lcom/kpad/root/MainActivity;->access$refreshMatch(Lcom/kpad/root/MainActivity;)V

    # 关闭菜单
    iget-object v1, p0, Lcom/kpad/root/KernelSelector;->popup:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_no_dismiss

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_no_dismiss
    return-void

    # ===== 显示选择菜单 =====
    :cond_show_menu
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/4 v1, 0x0

    const-string v2, "\u81ea\u52a8\uff08\u8ddf\u968f\u5185\u6838\uff09"

    invoke-direct {p0, v0, v1, v2}, Lcom/kpad/root/KernelSelector;->addItem(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    const/4 v1, 0x1

    const-string v2, "turner OS4.0.3"

    invoke-direct {p0, v0, v1, v2}, Lcom/kpad/root/KernelSelector;->addItem(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    const/4 v1, 0x2

    const-string v2, "turner OS4.0.4"

    invoke-direct {p0, v0, v1, v2}, Lcom/kpad/root/KernelSelector;->addItem(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    new-instance v1, Landroid/widget/PopupWindow;

    iget-object v2, p0, Lcom/kpad/root/KernelSelector;->activity:Lcom/kpad/root/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/kpad/root/KernelSelector;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    const/16 v2, 0x258

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    const/4 v2, -0x2

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    return-void
.end method
