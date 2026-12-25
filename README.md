# Android Root 折腾笔记

个人在 Android 上折腾 **BakaSU + susfs4ksu（SUSFS）+ LSPosed + Scene** 的实战记录，重点是过 Duck Detector 等检测工具时的配置与排障过程。

## 目录

- [01 · BakaSU 内置「SUSFS管理器」要开着](docs/01-bakasu-susfs-manager.md)
- [02 · SUSFS 路径隐藏：sus_path.txt 与 sus_path_loop.txt](docs/02-sus-path-config.md)
- [03 · config.sh 参考配置](docs/03-config-sh.md)
- [04 · Scene 与 Duck Detector](docs/04-scene-and-duck-detector.md)
- [05 · ZRAM 启动参数](docs/05-zram-boot-params.md)
- [06 · 开机持久化与日志排查](docs/06-persist-scripts.md)
- [07 · Duck Detector 检测项处理速查](docs/07-duck-detector-checklist.md)
- [08 · 常见问题（FAQ）](docs/08-faq.md)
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
