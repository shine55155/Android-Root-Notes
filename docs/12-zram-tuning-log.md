# ZRAM 调优实测记录

> 设备：红米 K50（rubens），内核 5.10.209-android12-9，ZRAM 参数 `1/lz4kd/8589934592`。

## 改动

- 压缩算法：`lz4kd`（内核 ZRAM 启动参数第二段）
- `vm.swappiness = 80`

## 实测数据

| 指标 | 数值 |
| --- | --- |
| 原始数据量 | 1521 MB |
| 压缩后占用 | 533 MB（约 35%） |
| 物理内存占用 | 约 627 MB |

## 结论与回退

- 内存紧张机型可以试 `lz4kd` + 较高 swappiness，观察一两天；
- 出现卡顿 / 异常就切回 `lz4` 或 `zstd`；
- ZRAM 参数格式见 [05 · ZRAM 启动参数](05-zram-boot-params.md)。
