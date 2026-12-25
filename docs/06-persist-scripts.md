# 开机持久化与日志排查

手动加的隐藏规则重启就没了，用这两类方式持久化：

1. **模块列表文件** `/data/adb/susfs4ksu/*.txt` —— 优先用；
2. **`/data/adb/service.d/` 开机脚本**（`chmod 755`）—— 处理列表覆盖不了的随机挂载等。

## 自带脚本模板

- [`scripts/reapply-sus-paths.sh`](../scripts/reapply-sus-paths.sh) — 不重启，运行时重新下发 `sus_path.txt` 和 `sus_path_loop.txt`
- [`scripts/99-scene-debugfs.sh`](../scripts/99-scene-debugfs.sh) — 开机后每 5 秒清理 Scene 的 debugfs 挂载

## 注意

- 脚本用 LF 换行，权限 `chmod 755`。
- 列表文件末尾必须带换行。
- 重启后先看日志：`/data/adb/ksu/susfs4ksu/logs/susfs1.log`
  - `grep -F '[sus_path]:' .../susfs1.log` 看哪些路径加成功
  - `grep sus_path_loop .../susfs1.log` 看循环路径是否加载
