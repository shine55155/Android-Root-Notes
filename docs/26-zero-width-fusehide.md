# 零宽漏洞与 FuseHide / FuseFixer

## 是什么

检测类 App 会通过 FUSE（MediaProvider）看 `/sdcard` 下的目录。有些隐藏方案只在常规列表里抹掉条目，但检测软件用带**零宽字符**（不可见字符）的文件名去 stat / readdir 时，仍能探测到「被隐藏的目录存在」——这就是常说的零宽漏洞。

## 谁在补

- **FuseHide**：Zygisk 模块版（需要 Zygisk 环境）；也有 LSPosed 版，两者只能开一处
- **FuseFixer**：LSPosed 模块，在 LSPosed 里启用；酷安帖子有适配新版 LSPosed 的二改版

## 使用注意

1. 两个不要同时开，选一个就行
2. 启用后软重启 / 重启，再用检测工具复扫
3. 隐藏应用列表（HMA-OSS）的「uid 过滤」也常要勾上
