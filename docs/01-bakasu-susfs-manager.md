# BakaSU 内置「SUSFS管理器」要开着

## 结论

最新版 BakaSU + 第三方 susfs4ksu 模块（sidex15 版，带 WebUI）时：

- **保持 BakaSU 内置「SUSFS管理器」开启**，内置页里的开关 / 列表保持默认留空；
- 所有隐藏设置只在 susfs4ksu WebUI 或 `/data/adb/susfs4ksu/config.sh` 里改；
- **不要关闭它**。

## 原因

`/data/adb/ksu/bin/ksu_susfs` 是指向 `/data/adb/ksud` 的硬链接，只有内置「SUSFS管理器」开启时这个文件才存在。

一旦关闭内置管理器，硬链接被删，susfs4ksu 模块的开机脚本调用 `ksu_susfs` 全部失败，模块等于失效。

## 实测

| 操作 | 结果 |
| --- | --- |
| 内置「SUSFS管理器」开启 | 第三方 susfs4ksu 模块可正常安装、开机生效 |
| 关闭内置管理器并重启 | 模块失效 |
| 重新打开内置管理器并重启 | 模块恢复 |

## 常见误区

网上「内置管理器与第三方模块冲突，建议关闭」的说法在 BakaSU 上不成立（实测关闭后会失效）。
