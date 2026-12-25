# Root 隐藏思路总览

隐藏不是某一个开关，而是「检测工具看什么，就把那一面遮住」。按检测面分：

| 检测面 | 检测工具会看什么 | 对应手段 |
| --- | --- | --- |
| 文件 / 路径 | `Android/data/<包名>`、cgroup、临时目录是否存在或可 stat | `sus_path.txt` / `sus_path_loop.txt`（见 02） |
| 挂载 | `mountinfo` 里的 susfs 挂载、debugfs、loop、overlay | `try_umount.txt`、`auto_try_umount`、`skip_legit_mounts`、开机 umount 脚本 |
| 应用列表 | 管理器包名 / 安装来源；HMA 隐藏与实际 FUSE stat 不一致 | 随机包名帮助有限；HMA-OSS；Scene 路径进 SUSFS |
| 启动参数 / 堆 | zygote 启动参数残留、`cmdline` | `spoof_cmdline`、AVC 欺骗相关开关 |
| 日志 / SELinux | AVC 日志、SELinux 状态 | `avc_log_spoofing`、隐藏 SELinux 修改 |
| 系统属性 / 环境 | Momo、NativeTest 的各类环境检测 | 按报告逐项处理，别一次全开 |

## 几条原则

1. **常用 App 不停用、不卸载**——改成自动隐藏它的痕迹。
2. **持久化靠列表文件 + 开机脚本**（`/data/adb/service.d/`），不要靠每次手动跑命令。
3. **一次只改一类**，改完重启复扫，方便定位是哪项起效。
4. **看日志**：`/data/adb/ksu/susfs4ksu/logs/susfs1.log` 是最直接的成功 / 失败依据。
5. 页面上的 `AUDIT_REVIEW` 红条不计入红黄，不用理。
