# 隐藏环境故障排查与救砖

## 刷完开不了机 / 卡开机

1. 进 recovery / fastboot，刷回之前备份的原 boot（或 init_boot）
2. 常见元凶：内核 KMI 选错、SUSFS 版本不稳（2.4.0）、模块冲突
3. 一次只刷一个模块就不容易彻底砖

## 装了模块后检测反而红了

- 回想最近一次改动，先停用 / 卸载最近刷的模块
- 看日志：`/data/adb/ksu/susfs4ksu/logs/susfs1.log`、`logcat | grep -i 关键词`
- 同一类检测面只留一个主力（见 16）

## 临时 root 重启后没 root 了

正常：临时模式正常重启会回到未 root 状态，重新提权即可。

## 常用救急命令

```sh
# 强停某应用后重开检测
am force-stop <包名>

# 看 zygote 启动参数
ps -A | grep -i zygote
cat /proc/<zygote 的 pid>/cmdline | tr '\0' ' '

# 看可疑挂载
grep -Ei 'susfs|overlay|debugfs' /proc/self/mountinfo
```
