# Scene 与 Duck Detector

目标：Scene（`com.omarea.vtools`）要一直用，不靠停用 / 卸载过关。

## 排查过的项目

| Duck Detector 项目 | 原因 | 处理 |
| --- | --- | --- |
| Dangerous Apps — HMA mismatch | Scene 被 HMA 隐藏，但 FUSE stat 还能看到 `/sdcard/Android/data/com.omarea.vtools` | 把该路径加进 SUSFS 隐藏（放 `sus_path_loop.txt`），或在 config.sh 开 `emulate_vold_app_data` |
| Mount — NativeTest peer group gap | Scene 自己挂了一个随机命名的 debugfs（`/dev/xxxx`） | 用开机脚本周期卸载，见 `scripts/99-scene-debugfs.sh` |
| Zygote heap residue | 之前用 ReSukisu 时启动参数残留，换 BakaSU 后复查 | 重新扫描确认 |

## 处理 Scene 的 debugfs 挂载

Scene 启动后会挂一个随机命名的 debugfs，Duck Detector 扫描时会把它算成异常挂载。
用 `scripts/99-scene-debugfs.sh` 开机后每 5 秒循环卸载一次：

```sh
umount -l "$mp"
nsenter -t 1 -m umount -l "$mp"
```

## 手动临时处理

```sh
# 找出 debugfs 挂载点（看第 5 列）
grep ' - debugfs ' /proc/self/mountinfo
# 卸载（挂载点换成实际路径）
umount -l /dev/xxxx
nsenter -t 1 -m umount -l /dev/xxxx
# 强停并重开 Duck Detector 再扫
am force-stop <Duck Detector 包名>
```

## 备注

- 页面红条为 `AUDIT_REVIEW`，不计红黄。
- 之前的 22 项 CLEAR 状态：Danger 0、Warning 0。
