# Android Root 折腾笔记

个人在 Android 上折腾 **BakaSU + susfs4ksu（SUSFS）+ LSPosed + Scene** 的实战记录，重点是过 Duck Detector 等检测工具时的配置与排障过程。

## 目录

### 基础配置

- [01 · BakaSU 内置「SUSFS管理器」要开着](docs/01-bakasu-susfs-manager.md)
- [02 · SUSFS 路径隐藏：sus_path.txt 与 sus_path_loop.txt](docs/02-sus-path-config.md)
- [03 · config.sh 参考配置](docs/03-config-sh.md)
- [04 · Scene 与 Duck Detector](docs/04-scene-and-duck-detector.md)
- [05 · ZRAM 启动参数](docs/05-zram-boot-params.md)
- [06 · 开机持久化与日志排查](docs/06-persist-scripts.md)
- [07 · Duck Detector 检测项处理速查](docs/07-duck-detector-checklist.md)
- [08 · 常见问题（FAQ）](docs/08-faq.md)
- [09 · ksu_susfs 命令与日志速查](docs/09-ksu-susfs-command-cheatsheet.md)

### 经验与教程

- [10 · 用 Action-Build 云编译 GKI 内核（教程）](docs/10-action-build-kernel-build.md)
- [11 · 红米 K50（rubens）DroidSpaces 容器内核构建笔记](docs/11-rubens-droidspaces-build.md)
- [12 · ZRAM 调优实测记录](docs/12-zram-tuning-log.md)
- [13 · BakaSU 管理器隐藏相关 FAQ](docs/13-bakasu-manager-hiding-faq.md)
- [14 · Root 隐藏思路总览](docs/14-root-hiding-overview.md)
- [15 · 重刷 / 换机后重建隐藏环境清单](docs/15-rebuild-checklist.md)
- [16 · NoMount 与 susfs4ksu 共用时的取舍](docs/16-nomount-with-susfs.md)

### 酷安教程笔记

- [17 · 酷安隐藏 Root 教程速览](docs/17-coolapk-hide-root-overview.md)
- [18 · KNJ蛙「保姆级 Root 隐藏环境搭建」要点](docs/18-coolapk-knjw-hide-module.md)
- [19 · 手动模块组合（临时 root / 免解 BL）](docs/19-coolapk-manual-module-combo.md)
- [20 · HMA-OSS 配置要点](docs/20-coolapk-hma-oss-config.md)
- [21 · 隐藏 Root 常见名词速查](docs/21-coolapk-glossary.md)
- [22 · 临时/永久 root 隐藏经验](docs/22-coolapk-temp-perm-root-experience.md)
- [23 · 避坑清单汇总](docs/23-coolapk-pitfalls.md)

### 补充专题

- [24 · SUSFS 挂载隐藏相关开关](docs/24-susfs-mount-hiding.md)
- [25 · Zygisk Next 常用设置项](docs/25-zygisk-next-settings.md)
- [26 · 零宽漏洞与 FuseHide / FuseFixer](docs/26-zero-width-fusehide.md)
- [27 · TEE、keybox 与 Play Integrity 速览](docs/27-tee-keybox-play-integrity.md)
- [28 · 模块刷入顺序与软重启模板](docs/28-flash-order-soft-reboot.md)
- [29 · 检测工具与报告怎么读](docs/29-detection-tools-report.md)
- [30 · 故障排查与救砖](docs/30-troubleshoot-recovery.md)

### 脚本

- [scripts/](scripts/) — 可直接抄的脚本模板

## 先看结论

1. BakaSU 内置「SUSFS管理器」保持**开启 + 留空**，所有隐藏规则只在 susfs4ksu WebUI 或 config.sh 里改。
2. `sus_path.txt` 里**不要给路径加等待秒数**；重启后按 `susfs1.log` 成功日志只保留有效路径。
3. `Android/data` 这类稍后才出现的目录放 `sus_path_loop.txt`，文件末尾必须带换行。
4. Scene 自己挂的 debugfs 用 `/data/adb/service.d/` 开机脚本周期卸载。
5. ZRAM 启动参数：`1/lz4kd/8589934592`（开启 / 算法 / 大小 8 GiB）。

## 环境

- Root：BakaSU（KernelSU 分支）
- 隐藏：sidex15 的 susfs4ksu 模块（带 WebUI）
- 应用：LSPosed、Scene、Duck Detector、Momo
