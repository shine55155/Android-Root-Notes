# 用 Action-Build 云编译 GKI 内核（教程）

[Action-Build](https://github.com/Numbersf/Action-Build)：用 GitHub Actions 给一加 / 联发科设备编译 GKI 2.0 内核，支持 SukiSU-Nova / KernelSU / KernelSU-Next / BakaSU / FinaSU，可选 SUSFS、KPM、ZRAM 等。

## 步骤（以 BakaSU + SUSFS、android12-5.10 为例）

1. **Fork** `Numbersf/Action-Build` 到自己的账号。
2. 进 fork 的 **Actions** 页，启用 workflow。
3. 选 **Build GKI Kernels**，在 Run workflow 表单里填：
   - `build_target`：`android12-5.10`
   - `build_kernel_version`：`true`
   - `kernel_version_filter`：`5.10.209`
   - `kernel_android_version`：`android12`
   - Root 方案：BakaSU（main 分支）；SUSFS：开启
   - 其余保持默认
4. 等运行结束，在 run 页面底部 **Artifacts** 下载 `AnyKernel3.zip`。
   - fork 仓库里 release job 会被跳过（只在原仓库发版），不用等 Release。
5. **先备份当前 boot**，再刷入 AnyKernel3。
6. 重启确认：`uname -r`、`uname -v` 是否对得上；进管理器确认内核版本。

## 怎么选 `build_target`

GKI KMI 由内核版本决定，不是机型。比如内核 `5.10.209-android12-9-00019-g4ea09a298bb4-ab12292661` 对应的就是 `android12-5.10`。
5.10 的 GKI 机型一加覆盖 mt6895、mt6983、sm8450、sm8475。

## 常见坑

| 现象 | 原因 / 处理 |
| --- | --- |
| fork 里一直看不到 Release | fork 不发 Release，去 run 的 Artifacts 下载 |
| 卡在 `Initialize Repo and Sync` | 云端 runner 连 `git.codelinaro.org:443` 超时，等上游恢复后重跑，或考虑镜像 / 自托管 |
| 刷完不开机 | 先确认 KMI 选对；刷回备份 boot |

参考：[Numbersf/Action-Build](https://github.com/Numbersf/Action-Build)
