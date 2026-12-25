# 常见问题

## 为什么重启后 WebUI 里 SUS路径 显示 0 / 很少？

- 模块先把统计写成 0，再按条处理，刚开机看会偏小；
- 更常见的原因：`sus_path.txt` 里给路径加了等待秒数，串行 sleep 拖住了整个开机流程。

去掉秒数：

```sh
sed -i 's/ [0-9][0-9]*$//' /data/adb/susfs4ksu/sus_path.txt
```

## 重启后 sus_path_loop 里的路径没生效，Duck 又能发现 Scene？

- `sus_path_loop.txt` 排在 `sus_path.txt` 之后处理，前面被等待阻塞时它也轮不到；
- 或文件末尾没换行，最后一行没被读入；
- 或目录开机时还不存在：`ls -ld /sdcard/Android/data/com.omarea.vtools` 确认。
- 可以先运行 `scripts/reapply-sus-paths.sh` 临时补加，再慢慢排查。

## 为什么 sus_path 重建后只剩几条？

`/sys/fs/cgroup/uid_*`、`/sys/fs/cgroup/apps/uid_*` 是动态目录，开机时大多不存在，只保留成功日志里真正加上的路径即可。

## 运行脚本时报了一堆 Path does not exist？

正常。`ksu_susfs` 只接受已存在的路径，不存在的 cgroup / 应用目录忽略即可；Scene 路径没报错就说明加上了。

## 提示系统安全更新补丁过期？

多见于已停止维护（EOL）的旧机型，属于系统本身的问题，不是 Root 导致的异常。
