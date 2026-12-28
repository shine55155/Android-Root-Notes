# 隐藏 Root 常见名词速查

| 名词 | 是什么 |
| --- | --- |
| **Zygisk Next** | 给 KernelSU / APatch 提供 Zygisk 运行环境，LSPosed、HMA-OSS 靠它跑 |
| **LSPosed** | Xposed 框架，各种 hook 模块跑在上面 |
| **HMA-OSS** | Hide My Applist 的开源版，隐藏应用列表 / 让 App 看不到别的 App |
| **零宽漏洞** | 检测工具用带零宽字符的文件名探测 FUSE / 文件列表，判断有没有隐藏应用 |
| **FuseHide / FuseFixer** | 补零宽漏洞的模块：FuseHide 有 Zygisk 模块版和 LSPosed 版；FuseFixer 是 LSPosed 模块 |
| **SUSFS** | 内核级隐藏（路径 / 挂载 / 进程 / 命令行为）；有「内核内置」和「LKM 模块」两种形态 |
| **susfs4ksu** | sidex15 的 SUSFS 用户态模块，带 WebUI，通过 `ksu_susfs` 和日志来配置 / 排查 |
| **SUSFS LKM** | 把 SUSFS 做成可加载内核模块（.ko），不用重编内核也能用，GKI 5.10 ~ 6.18 arm64 |
| **priority_uid** | SUSFS 按 uid 过滤 `getpriority` / `setpriority` / `ioprio_get` / `ioprio_set` 查询 |
| **PathMask** | 路径遮罩，按应用单独配路径清单（黑名单语义） |
| **NoMount** | 不产生挂载记录的文件重定向（元模块） |
| **TEESimulator** | TEE 模拟，配合 keybox 让 TEE / RKP 校验过 |
| **keybox** | TEE 密钥文件，Google 检测链路里要用；常见公开源：Specter、TAKR、Yuri 等 |
| **Play Integrity Fix (PIF)** | 修 Play Integrity（Play 完整性）检测，靠机型指纹 |
| **RKP** | Remote Key Provisioning，硬件密钥预置校验；厂商属性要对得上 keybox |
| **软重启** | Root 管理器自带的软重启；LKM 临时 root 正常重启会丢 root |
| **fgetpriority** | 早先独立的内核模块，过滤进程优先级类查询；新版 SUSFS 的 `priority_uid` 可替代 |
