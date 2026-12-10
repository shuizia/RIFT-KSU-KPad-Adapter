.class public Lcom/kpad/root/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final KERNEL_PROFILES:[[Ljava/lang/String;

.field private static final SHIZUKU_REQ:I = 0x3e9

.field private static final TMP:Ljava/lang/String; = "/data/local/tmp"


# instance fields
.field private btnRoot:Landroid/widget/Button;

.field private kernelRelease:Ljava/lang/String;

.field private matchedProfile:Ljava/lang/String;

.field private rootLayout:Landroid/widget/LinearLayout;

.field private volatile running:Z

.field private shizukuHint:Landroid/widget/TextView;

.field private shizukuStatusBadge:Landroid/widget/TextView;

.field private tvAndroid:Landroid/widget/TextView;

.field private tvDevice:Landroid/widget/TextView;

.field private tvKernel:Landroid/widget/TextView;

.field private tvKsu:Landroid/widget/TextView;

.field private tvLog:Landroid/widget/TextView;

.field private tvMatch:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$2RgFsFGqhpA7c9ZTAKlIvXpBS3g(Lcom/kpad/root/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->refreshShizuku()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    const-string v0, "6.6.118-android15-8-gf72a02f47f4b"

    const-string v1, "turner OS4.x.x\uff08\u5f53\u524d\uff09"

    .line 37
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kpad/root/MainActivity;->KERNEL_PROFILES:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/kpad/root/MainActivity;->matchedProfile:Ljava/lang/String;

    const-string v0, ""

    .line 42
    iput-object v0, p0, Lcom/kpad/root/MainActivity;->kernelRelease:Ljava/lang/String;

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/kpad/root/MainActivity;->running:Z

    return-void
.end method

.method private bigBtn(Ljava/lang/String;I)Landroid/widget/Button;
    .locals 1

    .line 266
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 267
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 268
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, -0x1

    .line 269
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 270
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0xa

    .line 271
    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p2, p1}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 272
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    return-object v0
.end method

.method private buildUi()V
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "#0d1117"

    .line 95
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const-string v2, "#161b22"

    .line 96
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const-string v3, "#e6edf3"

    .line 97
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const-string v4, "#8b949e"

    .line 98
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#316dca"

    .line 99
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    const-string v7, "#3fb950"

    .line 100
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    const-string v8, "#f85149"

    .line 101
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    .line 103
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    .line 104
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 106
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v9, 0x14

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v11, v12, v13, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 109
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 110
    invoke-virtual {v0, v1}, Lcom/kpad/root/MainActivity;->setContentView(Landroid/view/View;)V

    .line 113
    invoke-direct/range {p0 .. p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 114
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v11, "RIFT-KSU"

    const/16 v12, 0x18

    const/4 v13, -0x1

    .line 116
    invoke-direct {v0, v11, v12, v13, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v11, "CVE-2026-98260 \u00b7 posix cpu timer UAF"

    const/16 v12, 0xd

    const/4 v14, 0x0

    .line 117
    invoke-direct {v0, v11, v12, v5, v14}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "\u25cf \u5c31\u7eea"

    .line 119
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v0, v9, v12, v4, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    const/16 v9, 0xc

    .line 120
    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v11

    const/4 v15, 0x6

    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v4, v11, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    const-string v11, "#21262d"

    .line 121
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    const/16 v14, 0x10

    invoke-direct {v0, v14}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v15

    int-to-float v15, v15

    invoke-direct {v0, v13, v15}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    iget-object v4, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v13}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->card(I)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v13, "Shizuku"

    .line 129
    invoke-direct {v0, v13, v14, v3, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v13

    const-string v15, "\u68c0\u6d4b\u4e2d"

    .line 130
    invoke-direct {v0, v15, v12, v8, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    const/16 v15, 0xa

    .line 131
    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v12

    const/4 v14, 0x4

    invoke-direct {v0, v14}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v14}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v8, v12, v9, v10, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 132
    iget-object v8, v0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    const-string v9, "#3d1d1d"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v0, v4}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-direct {v0, v9, v10}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 133
    invoke-direct/range {p0 .. p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 134
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 136
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v13, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v8, "\u68c0\u6d4b Shizuku \u670d\u52a1\u72b6\u6001..."

    .line 140
    invoke-direct {v0, v8, v4, v3, v13}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/kpad/root/MainActivity;->shizukuHint:Landroid/widget/TextView;

    const/16 v8, 0x8

    .line 141
    invoke-direct {v0, v8}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->shizukuHint:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->card(I)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v9, "Root \u65b9\u6848"

    const/4 v10, 0x1

    const/16 v12, 0x10

    .line 148
    invoke-direct {v0, v9, v12, v3, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    invoke-direct/range {p0 .. p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v10, "KernelSU"

    const/high16 v12, 0x3f800000    # 1.0f

    .line 151
    invoke-direct {v0, v10, v7, v12}, Lcom/kpad/root/MainActivity;->gridBtn(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v9, "KernelSU: \u4e0d\u9650\u7248\u672c\uff0c\u4efb\u610f\u7248\u672c\u5747\u53ef"

    const/16 v10, 0xd

    const/4 v12, 0x0

    .line 162
    invoke-direct {v0, v9, v10, v5, v12}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->card(I)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u8bbe\u5907\u4fe1\u606f"

    const/4 v9, 0x1

    const/16 v10, 0x10

    .line 168
    invoke-direct {v0, v2, v10, v3, v9}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u5185\u6838"

    .line 170
    invoke-direct {v0, v1, v2}, Lcom/kpad/root/MainActivity;->infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvKernel:Landroid/widget/TextView;

    const-string v2, "Android"

    .line 171
    invoke-direct {v0, v1, v2}, Lcom/kpad/root/MainActivity;->infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvAndroid:Landroid/widget/TextView;

    const-string v2, "\u673a\u578b"

    .line 172
    invoke-direct {v0, v1, v2}, Lcom/kpad/root/MainActivity;->infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvDevice:Landroid/widget/TextView;

    const-string v2, "KSU \u7ba1\u7406\u5668"

    .line 173
    invoke-direct {v0, v1, v2}, Lcom/kpad/root/MainActivity;->infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvKsu:Landroid/widget/TextView;

    const-string v2, "\u5185\u6838\u9002\u914d"

    .line 174
    invoke-direct {v0, v1, v2}, Lcom/kpad/root/MainActivity;->infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    .line 175
    iget-object v2, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u91cd\u88c5 KernelSU \u7ba1\u7406\u5668"

    const/16 v9, 0xf

    const/4 v10, 0x0

    .line 179
    invoke-direct {v0, v1, v9, v5, v10}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    const/16 v9, 0x11

    .line 180
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 181
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-direct {v0, v10}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v9, v12, v13, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 182
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-direct {v0, v9, v10}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    iget-object v9, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    invoke-direct/range {p0 .. p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u5f00\u59cb\u63d0\u6743"

    .line 188
    invoke-direct {v0, v2, v6}, Lcom/kpad/root/MainActivity;->bigBtn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    .line 189
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x34

    invoke-direct {v0, v9}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v6, v10, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    iget-object v2, v0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    invoke-direct {v0, v15}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->hspace(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u6e05\u7a7a"

    .line 192
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->smallBtn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 193
    new-instance v6, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    invoke-direct {v0, v8}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->hspace(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u590d\u5236"

    .line 196
    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->smallBtn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 197
    new-instance v6, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, v0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    iget-object v2, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "#0a1420"

    .line 207
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/kpad/root/MainActivity;->card(I)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 208
    invoke-direct/range {p0 .. p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v6, "\u7ec8\u7aef\u8f93\u51fa"

    const/4 v9, 0x1

    .line 209
    invoke-direct {v0, v6, v4, v7, v9}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "0 \u884c"

    const/16 v6, 0xd

    .line 213
    invoke-direct {v0, v4, v6, v5, v7}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    invoke-direct {v0, v8}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/kpad/root/MainActivity;->space(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u6682\u65e0\u65e5\u5fd7\uff0c\u70b9\u51fb\u300c\u5f00\u59cb\u63d0\u6743\u300d\u540e\u8f93\u51fa\u5c06\u663e\u793a\u5728\u6b64"

    .line 216
    invoke-direct {v0, v2, v6, v3, v7}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    .line 217
    new-instance v3, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {v3}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 218
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 219
    iget-object v3, v0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 220
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x104

    .line 221
    invoke-direct {v0, v4}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    iget-object v2, v0, Lcom/kpad/root/MainActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    iget-object v1, v0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    new-instance v2, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private card(I)Landroid/widget/LinearLayout;
    .locals 5

    .line 238
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 239
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 240
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v1, 0x10

    .line 241
    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0xa

    .line 242
    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, p1, v1}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 320
    invoke-virtual {p0}, Lcom/kpad/root/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private execShell(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 368
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "sh"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 369
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 370
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 371
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 373
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 374
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const-string p1, ""

    return-object p1
.end method

.method private fillDeviceInfo()V
    .locals 6

    const-string v0, ")"

    :try_start_0
    const-string v1, "uname -r"

    .line 330
    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->execShell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kpad/root/MainActivity;->kernelRelease:Ljava/lang/String;

    .line 331
    iget-object v2, p0, Lcom/kpad/root/MainActivity;->tvKernel:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "?"

    if-eqz v1, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->kernelRelease:Ljava/lang/String;

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->tvAndroid:Landroid/widget/TextView;

    const-string v2, "ro.build.version.release"

    invoke-direct {p0, v2, v3}, Lcom/kpad/root/MainActivity;->prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "ro.build.version.sdk"

    invoke-direct {p0, v4, v3}, Lcom/kpad/root/MainActivity;->prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (API "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->tvDevice:Landroid/widget/TextView;

    const-string v2, "ro.product.marketname"

    const-string v4, "ro.product.model"

    invoke-direct {p0, v4, v3}, Lcom/kpad/root/MainActivity;->prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v2, v4}, Lcom/kpad/root/MainActivity;->prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "ro.product.device"

    .line 334
    invoke-direct {p0, v4, v3}, Lcom/kpad/root/MainActivity;->prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->tvKsu:Landroid/widget/TextView;

    const-string v1, "\u4efb\u610f\u7248\u672c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->matchKernel()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void
.end method

.method private gridBtn(Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 4

    .line 253
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 255
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 256
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 257
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0x8

    .line 258
    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result p2

    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, p2, v2, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const-string p2, "#21262d"

    .line 259
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p2, p1}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x2c

    invoke-direct {p0, p2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 261
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private hspace(I)Landroid/view/View;
    .locals 3

    .line 307
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 308
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private infoRow(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 7

    .line 289
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "#8b949e"

    .line 290
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-direct {p0, p2, v2, v1, v3}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    .line 291
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x6e

    invoke-direct {p0, v4}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x1e

    invoke-direct {p0, v5}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "..."

    const/4 v4, -0x1

    .line 292
    invoke-direct {p0, v1, v2, v4, v3}, Lcom/kpad/root/MainActivity;->tv(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 293
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 295
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method static synthetic lambda$log$6(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 544
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 540
    new-instance v0, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/kpad/root/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/kpad/root/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private matchKernel()V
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

    const-string v2, "\u2713 turner OS4.0.3-4.0.4"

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

    const-string v2, "\u2717 \u5f53\u524d\u7248\u672c\u4e0d\u652f\u6301\uff08\u5185\u6838\u672a\u9002\u914d\uff09"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "#f85149"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/kpad/root/MainActivity;->tvMatch:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public static synthetic access$refreshMatch(Lcom/kpad/root/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->matchKernel()V

    return-void
.end method

.method private prop(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "getprop "

    .line 359
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->execShell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    :catchall_0
    :cond_1
    :goto_0
    return-object p2
.end method

.method private refreshShizuku()V
    .locals 4

    .line 391
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->shizukuAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 392
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3e9

    .line 394
    :try_start_0
    invoke-static {v1}, Lrikka/shizuku/Shizuku;->requestPermission(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    :catchall_0
    :cond_0
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u8fd0\u884c\u4e2d"

    goto :goto_0

    :cond_1
    const-string v2, "\u672a\u8fd0\u884c"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_2

    const-string v1, "#3fb950"

    goto :goto_1

    :cond_2
    const-string v1, "#f85149"

    .line 397
    :goto_1
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 398
    iget-object v2, p0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->shizukuStatusBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v2, "#12331c"

    goto :goto_2

    :cond_3
    const-string v2, "#3d1d1d"

    .line 400
    :goto_2
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    .line 399
    invoke-direct {p0, v2, v3}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
    iget-object v1, p0, Lcom/kpad/root/MainActivity;->shizukuHint:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v0, "Shizuku \u670d\u52a1\u5df2\u8fd0\u884c\uff0c\u53ef\u4ee5\u76f4\u63a5\u63d0\u6743\u3002"

    goto :goto_3

    :cond_4
    const-string v0, "Shizuku \u670d\u52a1\u672a\u8fd0\u884c\u3002\u8bf7\u6253\u5f00 Shizuku\uff0c\u901a\u8fc7\u65e0\u7ebf\u8c03\u8bd5\u6216 root \u542f\u52a8\u670d\u52a1\u3002"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private releaseAssets()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "[*] \u63d0\u6743\u524d\u6e05\u7406\u65e7\u6b8b\u7559...\n"

    .line 476
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const-string v0, "libkhleak.so"

    const-string v1, "khleak"

    .line 477
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "libksud.so"

    const-string v2, "ksud"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "libksu.ko"

    const-string v3, "kernelsu_v331.ko"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-virtual {p0}, Lcom/kpad/root/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 483
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  base.apk: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    :try_start_0
    const-string v2, "pkill -f khleak 2>/dev/null; pkill -f rootd 2>/dev/null; rm -f /data/local/tmp/khleak /data/local/tmp/ksud /data/local/tmp/kernelsu_v331.ko /data/local/tmp/libkhleak.so /data/local/tmp/libksud.so /data/local/tmp/libksu.ko /data/local/tmp/kpad_root.log 2>/dev/null; true"

    .line 489
    invoke-direct {p0, v2}, Lcom/kpad/root/MainActivity;->shizukuProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 491
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  [!] \u6e05\u7406\u5f02\u5e38\uff08\u4e0d\u5f71\u54cd\u7ee7\u7eed\uff09: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    :goto_0
    const/4 v2, 0x0

    move v4, v2

    :goto_1
    const/4 v5, 0x3

    if-ge v4, v5, :cond_1

    .line 493
    aget-object v5, v0, v4

    .line 494
    aget-object v6, v5, v2

    const/4 v7, 0x1

    aget-object v5, v5, v7

    .line 495
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "unzip -o -j "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " lib/arm64-v8a/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " -d /data/local/tmp >/dev/null 2>&1 && mv -f /data/local/tmp/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " /data/local/tmp/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " && chmod 755 /data/local/tmp/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 500
    :try_start_1
    invoke-direct {p0, v6}, Lcom/kpad/root/MainActivity;->shizukuProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Process;->waitFor()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    .line 502
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "  [!] "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u89e3\u538b\u5f02\u5e38: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 504
    :goto_2
    new-instance v6, Ljava/io/File;

    const-string v7, "/data/local/tmp"

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x400

    div-long/2addr v6, v8

    goto :goto_3

    :cond_0
    const-wide/16 v6, 0x0

    :goto_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ("

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " KB)\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_1
    return-void
.end method

.method private roundBg(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 313
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 314
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 315
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 2

    .line 247
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private runShizuku(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 518
    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->shizukuProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 519
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 520
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 522
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 523
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 525
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    return-void
.end method

.method private runShizukuCapture(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 529
    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->shizukuProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 530
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 531
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 534
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 535
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 536
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private shizukuAlive()Z
    .locals 4

    .line 383
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 385
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[Shizuku] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private shizukuProcess(Ljava/lang/String;)Ljava/lang/Process;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 511
    const-class v0, Lrikka/shizuku/Shizuku;

    const-class v1, [Ljava/lang/String;

    const-class v2, [Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "newProcess"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 513
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const-string v1, "sh"

    const-string v2, "-c"

    .line 514
    filled-new-array {v1, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    filled-new-array {p1, v1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Process;

    return-object p1
.end method

.method private smallBtn(Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 277
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 278
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 279
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const-string p1, "#c9d1d9"

    .line 280
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const-string p1, "#21262d"

    .line 281
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, p1, v1}, Lcom/kpad/root/MainActivity;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 282
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/16 v1, 0x10

    .line 283
    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, p1, v1, p1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 284
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x4e

    invoke-direct {p0, v1}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x34

    invoke-direct {p0, v2}, Lcom/kpad/root/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private space(I)Landroid/view/View;
    .locals 3

    .line 301
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 302
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private startRoot()V
    .locals 8

    .line 409
    iget-boolean v0, p0, Lcom/kpad/root/MainActivity;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 411
    :cond_0
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->matchedProfile:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\n"

    if-nez v0, :cond_2

    .line 412
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->kernelRelease:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[\u00d7] \u5185\u6838\u672a\u9002\u914d\uff1a\n    "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const-string v0, "    \u672c\u5de5\u5177\u4ec5\u652f\u6301\u4e0b\u5217\u5185\u6838\uff1a\n"

    .line 413
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 414
    sget-object v0, Lcom/kpad/root/MainActivity;->KERNEL_PROFILES:[[Ljava/lang/String;

    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    aget-object v5, v5, v1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "    - "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "\n    \u4e3a\u4fdd\u62a4\u8bbe\u5907\uff0c\u5df2\u963b\u6b62\u63d0\u6743\u3002\u8bf7\u8054\u7cfb\u4f5c\u8005\u9002\u914d\u6b64\u5185\u6838\u3002\n"

    .line 415
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    return-void

    .line 418
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[\u221a] \u5185\u6838\u5339\u914d: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 419
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->shizukuAlive()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shizuku \u672a\u8fd0\u884c\uff01\u8bf7\u5148\u6253\u5f00 Shizuku App \u5e76\u542f\u52a8\u670d\u52a1\uff08\u65e0\u7ebf\u8c03\u8bd5\uff09\u3002\n"

    .line 420
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v0, 0x1

    .line 423
    iput-boolean v0, p0, Lcom/kpad/root/MainActivity;->running:Z

    .line 424
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 425
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 470
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 324
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private tryPullShizukuBinder()V
    .locals 5

    .line 63
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "content://moe.shizuku.privileged.api.shizuku"

    .line 65
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 67
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 68
    invoke-virtual {p0}, Lcom/kpad/root/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "getBinder"

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3, v4, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 70
    invoke-virtual {p0}, Lcom/kpad/root/MainActivity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "moe.shizuku.privileged.api.intent.extra.BINDER"

    .line 71
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 74
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "binder"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 75
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 76
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_1

    .line 77
    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 78
    invoke-virtual {p0}, Lcom/kpad/root/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lrikka/shizuku/Shizuku;->onBinderReceived(Landroid/os/IBinder;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private tv(Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 1

    .line 229
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    .line 231
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 232
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p1, "sans-serif"

    .line 233
    invoke-static {p1, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$buildUi$1$com-kpad-root-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 193
    iget-object p1, p0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$buildUi$2$com-kpad-root-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 0
    const-string p1, "clipboard"

    .line 198
    invoke-virtual {p0, p1}, Lcom/kpad/root/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 199
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "log"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "\u5df2\u590d\u5236"

    .line 200
    invoke-direct {p0, p1}, Lcom/kpad/root/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildUi$3$com-kpad-root-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 225
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->startRoot()V

    return-void
.end method

.method synthetic lambda$log$7$com-kpad-root-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 543
    iget-object p1, p0, Lcom/kpad/root/MainActivity;->tvLog:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    .line 544
    new-instance v0, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda7;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onCreate$0$com-kpad-root-MainActivity()V
    .locals 1

    .line 53
    new-instance v0, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/kpad/root/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startRoot$4$com-kpad-root-MainActivity()V
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/kpad/root/MainActivity;->btnRoot:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method synthetic lambda$startRoot$5$com-kpad-root-MainActivity()V
    .locals 9

    .line 0
    const-string v0, "uid=0"

    const-string v1, "\n"

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "[*] \u91ca\u653e\u6587\u4ef6\u5230 /data/local/tmp ...\n"

    .line 427
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 428
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->releaseAssets()V

    const-string v3, "chmod 755 /data/local/tmp/khleak /data/local/tmp/ksud && /data/local/tmp/khleak root --daemon > /data/local/tmp/kpad_root.log 2>&1; echo DONE_RC=$? >> /data/local/tmp/kpad_root.log"

    const-string v4, "[*] \u901a\u8fc7 Shizuku \u6267\u884c\u63d0\u6743\uff08shell \u8eab\u4efd\uff09...\n"

    .line 433
    invoke-direct {p0, v4}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 434
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->runShizuku(Ljava/lang/String;)V

    const-string v3, "cat /data/local/tmp/kpad_root.log 2>/dev/null"

    .line 436
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->runShizukuCapture(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 437
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 438
    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 439
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xc8

    if-le v7, v8, :cond_0

    invoke-virtual {v6, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 440
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v3, 0xfa0

    .line 444
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    const-string v3, "/data/local/tmp/khleak su -c id 2>&1"

    .line 445
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->runShizukuCapture(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 446
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "\n[\u2713] \u63d0\u6743\u6210\u529f\uff01rootd \u5df2\u5e38\u9a7b\n"

    .line 447
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const-string v3, "[*] \u52a0\u8f7d KernelSU \u6a21\u5757...\n"

    .line 448
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const-string v3, "/data/local/tmp/khleak su -c \'/data/local/tmp/ksud insmod /data/local/tmp/kernelsu_v331.ko allow_shell=1\' 2>&1"

    .line 449
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->runShizuku(Ljava/lang/String;)V

    const-wide/16 v3, 0xbb8

    .line 451
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    const-string v3, "su -c id 2>&1"

    .line 453
    invoke-direct {p0, v3}, Lcom/kpad/root/MainActivity;->runShizukuCapture(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 454
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "[\u2713] KernelSU \u5df2\u52a0\u8f7d\uff0csu \u53ef\u7528\n"

    .line 455
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    .line 456
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    const-string v0, "\n\u5b8c\u6210\uff01KernelSU \u7ba1\u7406\u5668\u4f1a\u663e\u793a\u300c\u5de5\u4f5c\u4e2d [\u8d8a\u72f1\u6a21\u5f0f]\u300d\n"

    .line 457
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "[!] \u6a21\u5757\u5df2\u52a0\u8f7d\u4f46 su \u6682\u4e0d\u53ef\u7528\uff0c\u7a0d\u7b49\u6216\u91cd\u8bd5\n"

    .line 459
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v0, "\n[\u00d7] \u672c\u8f6e\u63d0\u6743\u672a\u6210\u529f\uff08\u6982\u7387\u6027\uff09\uff0c\u91cd\u542f\u5e73\u677f\u540e\u91cd\u8bd5\n"

    .line 462
    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 467
    :goto_1
    iput-boolean v2, p0, Lcom/kpad/root/MainActivity;->running:Z

    .line 468
    new-instance v0, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/kpad/root/MainActivity;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 465
    :try_start_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n[\u9519\u8bef] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kpad/root/MainActivity;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 467
    iput-boolean v2, p0, Lcom/kpad/root/MainActivity;->running:Z

    .line 468
    new-instance v0, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/kpad/root/MainActivity;)V

    :goto_2
    invoke-virtual {p0, v0}, Lcom/kpad/root/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_1
    move-exception v0

    .line 467
    iput-boolean v2, p0, Lcom/kpad/root/MainActivity;->running:Z

    .line 468
    new-instance v1, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-virtual {p0, v1}, Lcom/kpad/root/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 469
    throw v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->buildUi()V

    .line 53
    :try_start_0
    new-instance p1, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/kpad/root/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/kpad/root/MainActivity;)V

    invoke-static {p1}, Lrikka/shizuku/Shizuku;->addBinderReceivedListenerSticky(Lrikka/shizuku/Shizuku$OnBinderReceivedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    :catchall_0
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->tryPullShizukuBinder()V

    .line 57
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->refreshShizuku()V

    .line 58
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->fillDeviceInfo()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 89
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 90
    invoke-direct {p0}, Lcom/kpad/root/MainActivity;->refreshShizuku()V

    return-void
.end method
