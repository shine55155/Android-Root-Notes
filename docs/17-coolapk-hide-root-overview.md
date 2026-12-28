# 酷安隐藏 Root 教程速览

最近翻了一圈酷安上的隐藏 Root / 过检测帖子，按路线整理一下（原帖链接见各篇末尾）。

## 三条主流路线

| 路线 | 适合谁 | 代表帖子 |
| --- | --- | --- |
| **一键整合包** | 新手，不想一个个模块配 | KNJ蛙「保姆级 Root 隐藏环境搭建」的 `knjw_hide`；月虹「一键隐藏」 |
| **手动组合模块** | 想自己控制每个环节 | 「临时 root 隐藏环境教程」的模块清单；「KernelSU - 隐藏环境篇」 |
| **临时 Root（免解 BL）** | 不想解锁 / 不能解锁 | 「最新版免解环境全过教程」（FinasSusSU LKM 越狱模式 + 系列模块） |

## 大家都会装的核心组件

- **Zygisk Next**：给 KernelSU / APatch 提供 Zygisk 运行环境
- **LSPosed**：Xposed 框架
- **HMA-OSS**（隐藏应用列表）：让检测 App 看不到别的应用
- **FuseHide / FuseFixer**：处理「零宽字符漏洞」，防止 FUSE 文件列表被探测
- **SUSFS**（内核级：susfs4ksu 模块 或 SUSFS LKM）：隐藏路径 / 挂载 / 进程
- **PathMask / NoMount**：路径遮罩 / 无挂载记录的文件重定向
- **TEESimulator + keybox + Play Integrity Fix**：过 Play Integrity / TEE 相关检测
- **RKP 厂商匹配**：让厂商属性与 keybox 对齐

## 通用流程（手动路线）

1. 找与内核 KMI 匹配的 Root 方案（KernelSU 系 / FinaSU / LKM 越狱）
2. 刷 Zygisk Next → 软重启
3. 刷 LSPosed → 软重启 → 确认已激活
4. 刷 HMA-OSS → 导入 / 新建黑名单模板 → 选目标应用
5. 装 FuseHide / FuseFixer 处理零宽
6. 刷 SUSFS 相关模块 → 配路径 / 挂载
7. 软重启后跑检测软件复扫

> 详细步骤见 18～22 篇；每篇末尾附原帖作者与酷安链接。
