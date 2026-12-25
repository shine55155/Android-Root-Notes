# Duck Detector 检测项处理速查

实测环境最终状态：Danger 0、Warning 0、Ready 22，Overall CLEAR/OK。
页面上的红色条 `AUDIT_REVIEW` 不计红黄。

| 项目 | 说明 | 处理 |
| --- | --- | --- |
| Dangerous Apps — HMA mismatch | Scene 被 HMA 隐藏，但 FUSE stat 仍能看到 `/sdcard/Android/data/com.omarea.vtools` | 把该路径加入 `sus_path_loop.txt`；或在 `config.sh` 开 `emulate_vold_app_data` |
| Mount — NativeTest peer group gap | 出现 Missing master ID（如 199927）；`Shell tmp view: Missing` 说明 `/data/local/tmp` 被隐藏 | 删掉 `sus_path.txt` 里的 `/data/local/tmp` 行；清空 `try_umount.txt` 自定义行；按需开 `auto_try_umount` 等开关 |
| Zygote heap residue | 之前用 ReSukisu 时的启动参数残留（`com.resukisu.resukisu`） | 换 BakaSU 后重新扫描复查 |
| Mount — Scene 的 debugfs | Scene 启动后挂载随机名 debugfs（`/dev/xxxx`） | 用 `scripts/99-scene-debugfs.sh` 周期卸载 |

## 复扫顺序

1. 强停 Duck Detector：`am force-stop <Duck Detector 包名>`
2. 重启 Duck Detector，重新扫描
3. 对照报告逐项看
