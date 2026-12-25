#!/system/bin/sh
# 99-scene-debugfs.sh
# 开机后循环检查并卸载 Scene 挂载的随机 debugfs（/dev/xxxx）
# 放置：/data/adb/service.d/99-scene-debugfs.sh
# 权限：chmod 755 /data/adb/service.d/99-scene-debugfs.sh
# 说明：只处理 /dev/ 下的 debugfs 挂载点；效果尚待充分验证，按自己环境调整

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done

while true; do
  for f in /proc/self/mountinfo /proc/1/mountinfo; do
    [ -r "$f" ] || continue
    awk '$0 ~ / - debugfs / {print $5}' "$f" 2>/dev/null | while IFS= read -r mp; do
      case "$mp" in
        /dev/*)
          umount -l "$mp" 2>/dev/null
          nsenter -t 1 -m umount -l "$mp" 2>/dev/null
          ;;
      esac
    done
  done
  sleep 5
done
