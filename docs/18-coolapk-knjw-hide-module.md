# 酷安教程要点：KNJ蛙「保姆级 Root 隐藏环境搭建」（knjw_hide）

- 作者：酷安 @KNJ蛙
- 帖子：《新手小白保姆级Root隐藏环境搭建完整实操教程》（更新日期 12.16，knjw_hide v1.8.6）
- 原帖：https://www.coolapk.com/feed/75650044

## 模块做了什么

- 刷入时按顺序自动装好所有子模块，重启自动写配置（Zygisk Next、HMA-OSS、PathMask、TEESimulator、RKP 厂商自动匹配等）
- HMA-OSS 预设隐藏清单内置 **378 个风险包名**（检测类、多开类、自动化类）
- 去掉了独立的 `fgetpriority` 内核模块，改由 **SUSFS 的 `priority_uid`** 实现（按 HMA-OSS 名单过滤 `getpriority` / `setpriority` / `ioprio_get` / `ioprio_set`）
- RKP 厂商自动匹配：默认黑名单模式，把 Duck Detector 加进名单
- PathMask：黑名单语义，名单外看到真实文件列表
- 「过 Google 检测」：WebUI 点开后把系统安全补丁日期改成「yyyy-mm-05」，配合有效 keybox + Play Integrity Fix 指纹使用
- keybox 获取：默认从 Specter 公开源，可选 TAKR / Yuri / 小米 / AOSP / mirvora 等

## 会装的子模块（刷入时自动装）

Zygisk Next、LSPosed、HMA-OSS Zygisk、HMA 预设配置、PathMask 2.9.1、NoMount、FuseHide 1.242（模块版）、KNJW SUSFS 1.5（自带 8 个内核分支 .ko 和加载器，按机型和页大小自动选，Magisk / APatch 也能加载）、ZN-Audit-Patch、TEESimulator v4.0、Duck ToolBox、RKP Manufacturer Auto-Match、Play Integrity Fix v4.10-inject-s。

## 装完还要手动做的

1. KernelSU → 超级用户：给 HMA-OSS、FuseHide、Shell 授 root
2. KernelSU → 设置：打开「隐藏 SELinux 修改记录」「默认卸载模块」
3. LSPosed → 设置：打开「禁用详细日志」「输出日志到守护进程」「状态通知」；「Xposed API 调用保护」保持关闭
4. 之前用 LSPosed 启用过 FuseHide 的，去 LSPosed → 模块把 FuseHide 关掉（现在是模块版，无需配置）
5. Keybox / PIF 指纹需要能访问 GitHub 才能拉取
6. 「过 Google 检测」：更新版本后开关会重置，重启后去 WebUI 再点一次

## 帖子里的提示

- SUSFS 2.4.0 属于不稳定模块，部分设备可能卡开机 / 不兼容，不行就关掉 SUSFS 模块
- `system.prop` 里图形相关属性默认全部关闭，确认机型支持再手动打开
- 刷前完整备份

原帖：https://www.coolapk.com/feed/75650044（作者 @KNJ蛙）
