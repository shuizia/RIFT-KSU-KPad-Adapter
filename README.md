# RIFT-KSU · Redmi K Pad (turner) 通用适配版

[![Release](https://img.shields.io/github/v/release/shuizia/RIFT-KSU-KPad-Adapter?style=flat-square)](https://github.com/shuizia/RIFT-KSU-KPad-Adapter/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%2017-blue.svg?style=flat-square)](#)
[![Device](https://img.shields.io/badge/Device-Redmi%20K%20Pad-orange.svg?style=flat-square)](#)

基于 **CVE-2026-98260**（posix cpu timer UAF）的一键提权工具适配项目，面向 Redmi K Pad（`turner` / `25079RPDCC`）。

本仓库提供已适配、可直接安装的 APK，以及完整的分析与适配脚本。

> ⚠️ 本项目仅用于**自有设备**与授权测试环境的技术研究。请遵守你所在地区的法律法规。

## ✨ 适配特性

- ✅ 同时适配 **OS4.0.3** 与 **OS4.0.4**
  - 两个系统版本内核一致：`6.6.118-android15-8-gf72a02f47f4b-abogki551678766-4k`
- ✅ 内核适配合并显示：`✓ turner OS4.0.3-4.0.4`
- ✅ 内核不匹配时显示红色「当前版本不支持」并拦截提权，避免误用
- ✅ Root 方案只保留 KernelSU，界面精简
- ✅ **不限 KernelSU 版本**，任意版本均可（不再写死 v3.3.1）
- ✅ v1.1 动态适配：检测到设备已有 KernelSU 环境时，**不再注入内置 v331 内核模块**，避免管理器提示"需要更新内核"；没有 KSU 时才兜底加载内置模块
- ✅ v1.2 内置模块升级到 **KernelSU v3.3.2（32767）**，配套 v3.3.2 管理器无版本提示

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

从 [Releases 页面](https://github.com/shuizia/RIFT-KSU-KPad-Adapter/releases) 下载最新的 `RIFT-KSU-4.0.3-4.0.4-v1.2-ko332.apk`（推荐）。

> **v1.2 配套 KernelSU 管理器版本：v3.3.2（32767）**。建议同时安装 [KernelSU v3.3.2 官方管理器](https://github.com/tiann/KernelSU/releases/download/v3.3.2/KernelSU_v3.3.2_32767-release.apk)，避免版本提示。旧版 `v1.1-dynamic.apk` / `universal.apk` 保留用于回退。

使用步骤：

1. 启动 Shizuku 服务（无线调试或 root 启动）
2. 安装 APK
3. 确认「内核适配」显示绿色 `✓`
4. 点击「开始提权」，等待日志输出 `提权成功` 与 `uid=0(root)`

> 本版签名与原版不同；若已安装旧版，需先卸载再安装。

## ❓ FAQ

**Q: 显示红色「当前版本不支持」怎么办？**

A: 说明你的设备内核前缀不在已适配范围内。请把 `uname -r` 的输出和机型/系统版本反馈到 Issues，作者可以据此添加新的内核前缀。

**Q: 支持其他机型吗？**

A: 本项目针对 Redmi K Pad（turner）的内核验证。其他机型即使内核相近也未经测试，显示红色即表示不支持。

**Q: 升级系统后失效了？**

A: 系统升级若更换内核，需要重新适配。请提供新内核版本。

**Q: KernelSU 版本有要求吗？**

A: 没有。v1.1 会先检测设备是否已有 KernelSU：已有则直接复用，不覆盖内核模块版本；没有时才使用内置 ko 兜底加载。因此不会出现"需要更新内核"的版本冲突提示。

## 📁 仓库结构

```
.
├── releases/                 # 可安装 APK
├── docs/                     # 适配说明 + 效果截图
│   ├── 适配说明.txt
│   └── screenshots/
├── scripts/                  # 适配/构建脚本
│   ├── build_final.py        # 基础适配 APK 生成
│   ├── build_selector.py     # DEX 替换重打包
│   ├── replace_match.py      # 内核匹配逻辑
│   ├── remove_capsules.py    # 精简 Root 方案
│   └── remove_ksu_version.py # 取消 KSU 版本写死
└── analysis/                 # 逆向分析脚本与 smali
    ├── quick_manifest.py     # payload.bin manifest 解析
    ├── extract_ops*.py       # OTA 分区提取
    ├── binary_intel.py       # native 库字符串提取
    ├── khleak_deep.py        # 利用库内核依赖分析
    ├── ko_vermagic.py        # KernelSU ko vermagic 解析
    └── MainActivity.smali    # 适配后的核心 Activity
```

## ⚠️ 风险提示

- 提权操作会修改系统状态（`/data/adb`、`/data/local/tmp`），可能导致设备保修失效或系统不稳定。
- `/data/local/tmp` 权限会被持久修改（重启不恢复），使用完毕后可执行 `khleak restore`。
- 请仅在你拥有完全控制权的设备上使用。作者不承担任何使用后果。

## 🙏 致谢

- 原 RIFT-KSU 项目与 CVE-2026-98260 研究者
- KernelSU / Shizuku 项目

## 📄 License

[MIT](LICENSE)
