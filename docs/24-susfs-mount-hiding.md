# SUSFS 挂载隐藏相关开关

SUSFS 除了藏路径（`sus_path`），还会处理挂载痕迹：对普通（非 su）进程隐藏 susfs 自己的挂载、伪装 mount id 等。

## 常见开关（`/data/adb/susfs4ksu/config.sh` 或 WebUI）

| 配置 | 作用 |
| --- | --- |
| `hide_sus_mnts_for_all_or_non_su_procs` | 对所有 / 非 su 进程隐藏 susfs 挂载 |
| `auto_try_umount` | 自动尝试卸载可疑挂载 |
| `skip_legit_mounts` | 跳过系统正常挂载，减少误伤 |
| `umount_for_zygote_iso_service` | 处理 zygote 隔离服务的挂载 |

## 自己验证一下

```sh
# 普通 shell 视角能看到的挂载
cat /proc/self/mountinfo | grep -Ei 'susfs|overlay|magisk|ksu'

# root 视角（su 能看到全部是正常的）
su -c 'cat /proc/self/mountinfo' | grep -Ei 'susfs|overlay|magisk|ksu'
```

> 要点：su 进程本身仍能看到全部挂载，不算异常；重点看普通 App / 非 su 进程能不能看到。
