# 红米 K50（rubens）DroidSpaces 容器内核构建笔记

`rubens-droidspaces-build`：红米 K50（rubens）的 DroidSpaces 容器内核自动构建（GKI kABI 保全路线，原厂驱动兼容 + KernelSU + NTsync）。

## 构建参数

| 项 | 值 |
| --- | --- |
| 固定 `KBUILD_BUILD_TIMESTAMP` | `Wed Aug 28 22:16:09 UTC 2024` |
| `KBUILD_BUILD_USER` | `build-user` |
| `KBUILD_BUILD_HOST` | `build-host` |
| `CONFIG_LOCALVERSION`（extra.config） | 配合上面几项生成完整 localversion |

为了让内核版本号与整个环境对得上：

- `uname -r` → `5.10.209-android12-9-00019-g4ea09a298bb4-ab12292661`
- `uname -v` → `#1 SMP PREEMPT Wed Aug 28 22:16:09 UTC 2024`

## 补丁与版本兼容

- 内核基线 5.10.209 对应 2024-05 安全补丁；系统补丁级别由 ROM 决定，不是内核。
- DroidSpaces 容器补丁选 **678**：实测只有 6_7_8 能干净应用到 5.10.209 的 `sched.h`，3_4_5、1_2_3 不适用。
- SUSFS 兼容线从 5.10.218 起；5.10.209 低于兼容线（部分仓库仍可构建 5.10.209）。

## 刷入实测

- AnyKernel3 刷到 `boot_a` 后，GKI 5.10.209-android12-9 正常启动，ZRAM 生效，无需刷回。
- Scene 附加模块(二)未激活时无冲突。

## 提示

- 上游仓库：`zhileforzhizhe/rubens-droidspaces-build`。
- 老机型（rubens 已 EOL）系统安全补丁可能停在 2024-11-01 左右——这是系统本身旧，不是 Root 异常。
