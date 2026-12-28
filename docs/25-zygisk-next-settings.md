# Zygisk Next 常用设置项（按酷安教程整理）

Zygisk Next 负责给 KernelSU / APatch 提供 Zygisk 运行环境，LSPosed、HMA-OSS、FuseHide 这些模块都靠它跑。

## 酷安教程里常改的几项

| 位置 | 设置 | 教程推荐 |
| --- | --- | --- |
| Zygisk Next 模块设置 | 内存隐藏方式 | 打开 |
| Zygisk Next 模块设置 | 使用 Zygisk Next 链接器 | 打开 |
| Zygisk Next 模块设置 | 排除列表策略 | 仅还原挂载 |
| Root 管理器 → 超级用户 → 检测 App | 自定义 → 卸载模块 | 关闭 |

## 注意事项

- 刷入 Zygisk Next 后先软重启，确认模块正常运行再继续装下一个。
- LSPosed 激活失败时，再点一次软重启通常就好。
- 如果 LSPosed 启用了 FuseHide 旧版，换模块版 FuseHide 时要记得把 LSPosed 里的关掉。
- 各人机型、系统不同，这些只是教程里的做法，按实际检测结果取舍。
