# config.sh 参考配置

`susfs4ksu` 的开关都在 `/data/adb/susfs4ksu/config.sh`（或 WebUI）里改，不要动 BakaSU 内置管理器。

排障时常用的几项：

| 配置 | 建议 | 说明 |
| --- | --- | --- |
| `hide_sus_mnts_for_all_or_non_su_procs` | `1` | 对普通进程隐藏 susfs 挂载 |
| `auto_try_umount` | 开 | 自动尝试卸载可疑挂载 |
| `skip_legit_mounts` | 开 | 跳过系统正常挂载，减少误伤 |
| `umount_for_zygote_iso_service` | 开 | 处理 zygote 隔离服务挂载 |
| `avc_log_spoofing` | 开 | 伪造 AVC 日志 |
| `emulate_vold_app_data` | 开 | 模拟 vold 的 app data（应对 `Android/data` 被 FUSE stat 命中） |
| `hide_loops` | 关 | loop 设备隐藏，按自己环境取舍 |

> 附：`try_umount.txt` 保留默认 4 条即可，清空后 WebUI 的「尝试卸载」计数会变 0。
