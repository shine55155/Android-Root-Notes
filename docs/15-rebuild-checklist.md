# 重刷 / 换机后重建隐藏环境清单

按顺序做，每步核对通过再下一步：

- [ ] 1. 备份当前 boot 分区，记录可用内核版本
- [ ] 2. 刷入带 KernelSU / BakaSU + SUSFS 的 GKI 内核（AnyKernel3）
- [ ] 3. 安装对应管理器（BakaSU）
- [ ] 4. 开启内置「**SUSFS管理器**」，内部**留空**（别关它）
- [ ] 5. 安装 susfs4ksu 模块（sidex15 版，带 WebUI）
- [ ] 6. 写入 `config.sh` 开关（见 03）
- [ ] 7. 整理 `sus_path.txt`（只留有效的） / `sus_path_loop.txt`（`Android/data` 路径，末尾换行）
- [ ] 8. `try_umount.txt` 保留默认 4 条
- [ ] 9. 放好 `/data/adb/service.d/99-scene-debugfs.sh` 并 `chmod 755`
- [ ] 10. 重启 → WebUI 看 SUS 路径计数 → `grep -F '[sus_path]:' susfs1.log`
- [ ] 11. 跑 Duck Detector / Momo 复扫，对照 07 逐项处理
- [ ] 12. 备份一份 `/data/adb/susfs4ksu` 目录，下次重刷直接还原

## 最容易翻车的三处

1. 关了 BakaSU 内置 SUSFS管理器 → `ksu_susfs` 没了，模块全失效（见 01）
2. `sus_path.txt` 加等待秒数 → 开机卡住、sus_path_loop 被阻塞（见 02）
3. 列表文件末尾缺换行 → 最后一行不生效（见 02）
