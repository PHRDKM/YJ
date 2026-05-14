#!/bin/bash
u_p1="https://github.com/PHRDKM/iHerb/raw/refs/heads/main/%E6%A8%A1%E5%9D%971.zip"
u_p2="https://github.com/PHRDKM/iHerb/raw/refs/heads/main/%E6%A8%A1%E5%9D%972.zip"
u_app="https://raw.githubusercontent.com/PHRDKM/iHerb/refs/heads/main/%E6%A8%A1%E5%9D%97%E8%BF%90%E8%A1%8C%E7%A8%8B%E5%BA%8F.zip"
base="/storage/emulated/0/Download"
tmp="$base/tmp_cache"
final_dir="$base/iHerb环境模块"

mkdir -p "$tmp" "$final_dir"

echo "=== 开始下载文件 ==="
curl -A "Mozilla/5.0" -sLo "$tmp/p1.zip" "$u_p1" || { echo "模块1下载失败"; exit 1; }
curl -A "Mozilla/5.0" -sLo "$tmp/p2.zip" "$u_p2" || { echo "模块2下载失败"; exit 1; }
curl -A "Mozilla/5.0" -sLo "$tmp/app.zip" "$u_app" || { echo "运行程序下载失败"; exit 1; }

echo "=== 解压文件 ==="
# 模块1+2解压到临时目录，直接合并内容
unzip -oq "$tmp/p1.zip" -d "$final_dir" || { echo "模块1解压失败"; exit 1; }
unzip -oq "$tmp/p2.zip" -d "$final_dir" || { echo "模块2解压失败"; exit 1; }

# 运行程序也直接解压到最终目录，不单独建文件夹
unzip -oq "$tmp/app.zip" -d "$final_dir" || { echo "运行程序解压失败"; exit 1; }

echo "=== 清理临时文件 ==="
rm -rf "$tmp"
rm -f "$0"

echo "=== 操作完成！文件已保存到：$final_dir ==="
