# NoMount 与 susfs4ksu 共用时的取舍

两者可以同装，不冲突；但隐藏功能有重叠，挂载类的自动隐藏会「空转」（两边都在处理同一批挂载）。

参考取舍（按实测调整）：

- 关闭 **自动尝试卸载**、**隐藏 SUS_MOUNTS**
- 清空 `sus_mount` / `try_umount` 里的自定义项
- 保留 `sus_path` 以及 CMDLINE、AVC 欺骗
- `sus_kstat`（nlink 730）取消
- 排除页留空

原则：同一类检测面只留一个主力，避免互相打架后反而露出破绽。
