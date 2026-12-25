# ZRAM 启动参数

KernelSU 系内核（Action-Build 等构建产物）的 ZRAM 启动参数格式：

```
ZRAM(0关闭1开启)/算法名/大小
```

示例：

```
1/lz4kd/8589934592
```

| 段 | 值 | 含义 |
| --- | --- | --- |
| 开关 | `1` | 开启 ZRAM（`0` 关闭） |
| 算法 | `lz4kd` | 压缩算法 |
| 大小 | `8589934592` | 字节，即 8 GiB |

参考：[Numbersf/Action-Build](https://github.com/Numbersf/Action-Build)
