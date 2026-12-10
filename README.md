# RIFT-KSU · Redmi K Pad (turner) 通用适配版

基于 **CVE-2026-98260**（posix cpu timer UAF）的一键提权工具适配项目，面向 Redmi K Pad（`turner` / `25079RPDCC`）。

本仓库提供已适配、可直接安装的 APK，以及完整的分析与适配脚本。

## ✨ 适配特性

- ✅ 同时适配 **OS4.0.3** 与 **OS4.0.4**
  - 两个系统版本内核一致：`6.6.118-android15-8-gf72a02f47f4b-abogki551678766-4k`
- ✅ 内核适配合并显示：`✓ turner OS4.0.3-4.0.4`
- ✅ 内核不匹配时显示红色「当前版本不支持」并拦截提权，避免误用
- ✅ Root 方案只保留 KernelSU，界面精简
- ✅ **不限 KernelSU 版本**，任意版本均可（不再写死 v3.3.1）

## 📷 效果预览

**适配主界面**

![适配主界面](docs/screenshots/01-main-adapted.png)

**提权成功日志**

![提权成功日志](docs/screenshots/02-root-success.png)

## 🔧 工作原理

提权链：

```
Shizuku (shell) 
  → khleak (CVE-2026-98260, posix cpu timer UAF)
  → rootd 常驻 uid=0 + FULLCAP
  → ksud insmod kernelsu.ko
```

为什么 4.0.3 / 4.0.4 可以通用：

- `libkhleak.so` 的内核结构偏移（slide / task_struct / cred / slab）全部在运行时从 `kallsyms` + kprobe **动态计算**，不依赖硬编码 build id。
- KernelSU 的 `kernelsu.ko` vermagic 由 ksud 运行时 patch，跨内核加载。
- 两个系统版本内核版本完全相同，因此同一套利用代码直接通用。

## 📦 下载与安装

| 文件 | 说明 |
|---|---|
| [`releases/RIFT-KSU-4.0.3-4.0.4-universal.apk`](releases/RIFT-KSU-4.0.3-4.0.4-universal.apk) | 适配版 APK（v2/v3 签名） |
| [`signing/rift404.jks`](signing/rift404.jks) | 签名密钥（密码 `rift404`） |

> 原版与本版签名不同；若已安装旧版，需先卸载再安装。后续更新需使用同一密钥签名才能覆盖安装。

使用步骤：

1. 启动 Shizuku 服务（无线调试或 root 启动）
2. 安装 APK
3. 确认「内核适配」显示绿色 `✓`
4. 点击「开始提权」，等待日志输出 `提权成功` 与 `uid=0(root)`

## 📁 仓库结构

```
.
├── releases/                 # 可安装 APK
├── signing/                  # 签名密钥
├── docs/
│   ├── 适配说明.txt           # 详细适配说明
│   └── screenshots/          # 效果截图
├── scripts/                  # 适配/构建脚本
│   ├── build_final.py        # 基础适配 APK 生成（v1 签名原型）
│   ├── build_selector.py     # DEX 替换重打包
│   ├── replace_match.py      # matchKernel 独立内核前缀逻辑
│   ├── remove_capsules.py    # 移除多余 Root 方案胶囊
│   └── remove_ksu_version.py # 取消 KernelSU 版本写死
└── analysis/                 # 逆向分析脚本与 smali
    ├── quick_manifest.py     # payload.bin manifest 解析
    ├── extract_ops*.py       # OTA 分区提取尝试
    ├── binary_intel.py       # native 库字符串提取
    ├── khleak_deep.py        # 利用库内核依赖分析
    ├── ko_vermagic.py        # KernelSU ko vermagic 解析
    ├── MainActivity.smali    # 适配后的核心 Activity
    └── KernelSelector.smali  # 版本选择组件（历史）
```

## ⚠️ 注意事项

- 本项目用于自有设备与沙盒环境的技术研究。
- 升级系统后若内核变化导致显示红色「当前版本不支持」，说明内核前缀变化，需要重新适配。
- 提权状态位于 `/data/adb` 与 `/data/local/tmp`，卸载重装 App 不影响。

## 🙏 致谢

- 原 RIFT-KSU 项目与 CVE-2026-98260 研究者
- KernelSU / Shizuku 项目
