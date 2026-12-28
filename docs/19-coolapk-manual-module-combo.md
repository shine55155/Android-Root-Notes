# 酷安教程要点：手动模块组合（临时 root / 免解 BL）

整理自两篇酷安帖子：

- @酷酷小奇奇《临时root隐藏环境教程》 https://www.coolapk.com/feed/75704069
- @AiMiLi《最新版免解环境全过教程》 https://www.coolapk.com/feed/75512047

## 模块清单（@酷酷小奇奇 版）

- `HMA-OSS-master-179-UID-7.3.zip`
- `LSPosed-v2.2.3-7982-release.zip`
- `Zygisk-Next-1.5.3-880-22a1bf5-release.zip`
- `异常进程丨免解设备.zip`
- `zygisk_iohide-v2.0.1.zip`
- `FuseFixer.apk`（作者二改版，适配新版 LSPosed；原版可能存储挂载异常）

流程要点：

1. 同时刷入以上模块 → 用 Root 管理器自带「软重启」
2. Root 管理器里打开「隐藏 SELinux 修改」「AVC 日志伪装」「隐藏可疑挂载」
3. LSPosed 里启用 FuseFixer
4. 配 HMA：模板管理 → 创建黑名单模板 → 「0 个应用不可见」加与 root 有关的应用 → 「0 个应用使用此模板」加检测应用 / 游戏 → 保存 → 应用管理里把「uid 过滤」也勾上
5. 软重启
6. Zygisk Next 设置：打开「内存隐藏方式」「使用 Zygisk Next 链接器」；排除列表策略选「仅还原挂载」；在超级用户里给检测 App 选「自定义」并关「卸载模块」
7. 用「异常进程丨免解设备」模块软重启

## 免解 BL 路线（@AiMiLi 版）

1. 装 FinaSU（FinasSusSU）管理器，用「手榴弹 / 专家模式」提权拿 LKM 越狱模式 → 管理器右上角软重启
2. 依次刷：Zygisk Next → LSPosed → HMA-OSS Zygisk（还原黑名单备份 json）→ FuseHide → 隐藏应用列表生效的 `fgetpriority` → SUSFS LKM（或管理器自带 SUS）→「异常进程 soft_restart_fix」
3. 每次刷完软重启；LKM SUSFS 管理器里先重扫 → 点预设路径 → 全部勾选追加
4. 临时模式**只能软重启**，正常重启会丢 root

### 帖子里给的 SUS 路径参考

```
/data/adb
/data/adb/ksu
/data/adb/modules
/data/adb/ksu/bin
/data/adb/post-fs-data.d
/data/adb/service.d
/storage/local/tmp
```

原帖还列了 `com.byyoung.setting`、`com.luckyzyx.luckkytool` 等工具的 `Android/data`、`Android/obb`、`Android/media` 路径，按自己装了哪些工具增减。
