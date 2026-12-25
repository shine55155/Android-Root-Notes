# SUSFS 路径隐藏：sus_path.txt 与 sus_path_loop.txt

## 文件位置

| 文件 | 作用 |
| --- | --- |
| `/data/adb/susfs4ksu/sus_path.txt` | 开机时一次性 `add_sus_path` 的路径 |
| `/data/adb/susfs4ksu/sus_path_loop.txt` | 开机后循环检查 / 补加的路径（如 `/sdcard/Android/data/...`） |
| `/data/adb/susfs4ksu/try_umount.txt` | 尝试卸载的挂载点（默认 4 条保留即可） |
| `/data/adb/susfs4ksu/config.sh` | 各开关 |

## 基本规则

1. 一行一个路径，**文件末尾必须有换行**。
2. 文件里 `#` 开头的行是注释示例，保留别删。
3. 新装的 App 的 `/sdcard/Android/data/<包名>` 路径放 `sus_path_loop.txt`，例如 Scene 的 `/sdcard/Android/data/com.omarea.vtools`。
4. **不要在路径末尾加等待秒数**（如 `路径 60`）。

## 为什么不加等待秒数

- 模块的 `boot-completed.sh` 先串行处理 `sus_path.txt`，再处理 `sus_path_loop.txt`；
- `/sys/fs/cgroup/uid_*`、`/sys/fs/cgroup/apps/uid_*` 这类动态目录开机时还不存在，只在对应 App 运行时才出现；
- 每条 `sleep 60` 会让 `sus_path.txt` 拖到几十分钟，排在后面的 `sus_path_loop.txt` 被阻塞 → Duck Detector 又能发现 Scene；
- 等待期间统计文件先写 `sus_path=0`，WebUI 看起来「全部归零」。

## 清理失效路径（按开机日志重建）

开机后看成功日志，只保留真正加上的路径：

```sh
# 1. 备份
cp /data/adb/susfs4ksu/sus_path.txt /data/adb/susfs4ksu/sus_path.txt.bak

# 2. 如果之前加过等待秒数，先去掉（只删「空格+数字」，不动 uid 数字）
sed -i 's/ [0-9][0-9]*$//' /data/adb/susfs4ksu/sus_path.txt

# 3. 按本次开机成功日志重建有效项
grep -F '[sus_path]:' /data/adb/ksu/susfs4ksu/logs/susfs1.log | awk '{print $NF}' | sort -u > /data/adb/susfs4ksu/sus_path.txt
```

实测参考：重建后 `sus_path.txt` 约 9 条有效路径（原来的 45+ 条 cgroup 路径大多开机时不存在）；`sus_path_loop.txt` 约 18 条 `/sdcard/Android/data/...` 路径（含 Scene）。

## 验证

```sh
grep sus_path_loop /data/adb/ksu/susfs4ksu/logs/susfs1.log
ls -ld /sdcard/Android/data/com.omarea.vtools
```

重启后在 susfs4ksu WebUI 核对「SUS路径」计数。

## 不重启临时补加（运行时）

见 [`scripts/reapply-sus-paths.sh`](../scripts/reapply-sus-paths.sh)。
`ksu_susfs` 只对已存在的路径生效，报 `Path does not exist` 的（不存在的 cgroup / 应用目录）忽略即可。
