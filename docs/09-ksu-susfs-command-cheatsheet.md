# `ksu_susfs` 命令与日志速查

`/data/adb/ksu/bin/ksu_susfs` 是 BakaSU 内置 SUSFS 管理器的命令行入口（指向 `/data/adb/ksud` 的硬链接），susfs4ksu 模块的开机脚本就是靠它下发规则的。

> 前提：BakaSU 内置「SUSFS管理器」必须开着，否则这个文件不存在。

## 常用命令

```sh
# 版本
/data/adb/ksu/bin/ksu_susfs show version

# 加一条普通 sus_path（一次性）
/data/adb/ksu/bin/ksu_susfs add_sus_path /sdcard/Android/data/com.omarea.vtools

# 加一条循环 sus_path（sus_path_loop）
/data/adb/ksu/bin/ksu_susfs add_sus_path_loop /sdcard/Android/data/com.omarea.vtools
```

其它子命令以 `ksu_susfs` 实际输出的帮助为准。

## 批量重新下发（不重启）

见 [`scripts/reapply-sus-paths.sh`](../scripts/reapply-sus-paths.sh)。

## 看日志

```sh
# 本次开机成功加入的 sus_path
grep -F '[sus_path]:' /data/adb/ksu/susfs4ksu/logs/susfs1.log

# 循环路径有没有加载
grep sus_path_loop /data/adb/ksu/susfs4ksu/logs/susfs1.log

# 内核侧报错 / 痕迹
dmesg | grep -iE "sus_path|omarea" | tail -20
```

## 判断某条路径是否真的在隐藏

```sh
# 目录在不在
ls -ld /sdcard/Android/data/com.omarea.vtools

# 看 mountinfo（只读排查用）
grep -i omarea /proc/self/mountinfo
```

日志里出现 `Error: Path does not exist` 说明路径本身不存在，直接忽略；只有没报错才说明加上了。
