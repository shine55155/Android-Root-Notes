# BakaSU 管理器隐藏相关 FAQ

## 随机包名 / 旧版 Spoofed-Manager 能隐藏管理器吗？

旧版 Spoofed-Manager 构建只做两件事：

1. 每次随机生成三段 6 位小写字母的包名；
2. `IS_SPOOFED_BUILD` 让 `versionName` 多一个 `-spoofed` 后缀。

**不改**应用名、图标、代码、`libksud.so` 和签名——和「固定签名 + 随机包名」等价。

实测：

- 只随机包名仍然会被检测软件判为 ROOT 管理器；
- 重新加回旧 Spoofed 构建也没有改善；
- `-spoofed` 后缀实测不生效（疑似 `isSpoofedBuild` 声明在 `managerVersionName` 之后）。

上游（BakaSU PR #642）的方向是把「应用列表隐藏」交给 HMA-OSS，此方向当时未验证。

## 「由 Kernel 管理」怎么弄？

只有 **LKM / 越狱模式**（boot 里没有内置 KSU）能用「自定义证书 + 受信 LKM」方案：

1. 把自用固定签名证书的 size / hash 编进各 arm64 KMI 的 `kernelsu.ko`；
2. 用 `repack-ksud.py` 嵌入 `libksud.so`，再 `repack_apk.py` 签名打包；
3. 重启后在管理器首页点「越狱」加载内置 LKM。

如果你用的是第三方 GKI 内核（KSU 已内置内核、内核不加载 APK 里的 LKM），该方案**不适用**：想让内核认自签 APK，得把证书编进内核源码重新编译刷机。

## 「动态管理器配置」是什么？

用于登记其他 / 重签名管理器的 **V2 签名大小** 与 **64 位 SHA-256**，方便内核识别多个管理器签名，**和 Root 隐藏无关**。
只用 BakaSU 管理器时显示「未启用」属正常，不用设置。
