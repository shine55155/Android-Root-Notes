#!/system/bin/sh
# reapply-sus-paths.sh
# 不重启，把 sus_path.txt / sus_path_loop.txt 重新下发给 SUSFS
# 用法（root）：sh reapply-sus-paths.sh
# 输出里大量 "Path does not exist" 属正常（不存在的 cgroup / 应用目录），忽略即可

KSU_SUSFS=/data/adb/ksu/bin/ksu_susfs
DIR=/data/adb/susfs4ksu

[ -x "$KSU_SUSFS" ] || { echo "找不到 $KSU_SUSFS（检查 BakaSU 内置 SUSFS管理器 是否开启）"; exit 1; }

while IFS= read -r p; do
  [ -z "$p" ] && continue
  case "$p" in \#*) continue ;; esac
  "$KSU_SUSFS" add_sus_path "$p"
done < "$DIR/sus_path.txt"

while IFS= read -r p; do
  [ -z "$p" ] && continue
  case "$p" in \#*) continue ;; esac
  "$KSU_SUSFS" add_sus_path_loop "$p"
done < "$DIR/sus_path_loop.txt"

echo "已重新下发 sus_path 与 sus_path_loop"
