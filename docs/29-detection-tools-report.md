# 常见检测工具与报告怎么读

| 工具 | 看什么 |
| --- | --- |
| **Duck Detector** | 分类报告：Danger / Warning / Ready 项，Mount、Dangerous Apps、Zygote 等 |
| **Momo** | 环境检测，列出 root / 异常项 |
| **NativeTest** | native 层检测（peer group、master ID 等） |
| **春秋检测** | 综合环境检测 |

## Duck Detector 报告里常见项

- `Dangerous Apps — HMA mismatch`：HMA 隐藏了，但 FUSE stat 还能看到目录
- `Mount — NativeTest peer group gap` / `Missing master ID`：挂载或 master ID 对不上
- `Zygote heap residue`：zygote 启动参数残留
- 红色条 `AUDIT_REVIEW`：不计红黄，不用理

## 读报告原则

1. 先看红（Danger），再看黄（Warning）
2. 一次只改一项，改完重启复扫
3. 全绿参考：Danger 0、Warning 0、22 项 Ready（实际数字随机型 / 版本变化）
