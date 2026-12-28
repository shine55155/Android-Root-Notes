# 模块刷入顺序与软重启模板

按酷安教程整理的一份时间线模板（每个箭头后都软重启一次确认）：

1. Root 方案（KernelSU 系 / FinaSU / LKM 越狱）
2. Zygisk Next
3. LSPosed → 确认已激活
4. HMA-OSS（+ 黑名单模板）
5. FuseHide / FuseFixer
6. SUSFS 相关
7. 附加修复模块（如 soft_restart_fix）
8. 跑检测

## 每次软重启后检查

- 管理器主页是否正常显示 root
- LSPosed 是否显示「已激活」
- Zygisk Next 是否运行中
- 新刷的模块是否出现在模块列表里

## 提醒

- 临时 root 只能软重启，正常重启会掉 root
- 每刷一个模块确认生效再继续，出了问题容易定位是哪一步
