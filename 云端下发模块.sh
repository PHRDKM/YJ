#!/bin/bash

u_p1="https://github.com/PHRDKM/iHerb/raw/refs/heads/main/%E6%A8%A1%E5%9D%971.zip"
u_p2="https://github.com/PHRDKM/iHerb/raw/refs/heads/main/%E6%A8%A1%E5%9D%972.zip"
u_app="https://raw.githubusercontent.com/PHRDKM/iHerb/refs/heads/main/%E6%A8%A1%E5%9D%97%E8%BF%90%E8%A1%8C%E7%A8%8B%E5%BA%8F.zip"

base="/storage/emulated/0/Download"
tmp="$base/tmp_cache_$$"
final_dir="$base/iHerb环境模块"
run_dir="$tmp/运行程序"
zlf_dir="$tmp/zlf"

rm -rf "$tmp" 2>/dev/null
mkdir -p "$tmp" "$final_dir" "$run_dir" "$zlf_dir"

echo "=== 下载文件 ==="
curl -A "Mozilla/5.0" -sLo "$tmp/app.zip" "$u_app" || exit 1
curl -A "Mozilla/5.0" -sLo "$tmp/p1.zip" "$u_p1" || exit 1
curl -A "Mozilla/5.0" -sLo "$tmp/p2.zip" "$u_p2" || exit 1

echo "=== 解压运行程序 ==="
unzip -oq "$tmp/app.zip" -d "$run_dir" || exit 1

echo "=== 解压模块1+2到 zlf ==="
unzip -oq "$tmp/p1.zip" -d "$zlf_dir" || exit 1
unzip -oq "$tmp/p2.zip" -d "$zlf_dir" || exit 1

echo "=== 将 zlf 放入运行程序根目录 ==="
cp -r "$zlf_dir" "$run_dir/"

echo "=== 移动最终文件夹到目标位置 ==="
final_folder="$final_dir/"
rm -rf "$final_folder"
mv "$run_dir" "$final_folder"

echo "=== 清理临时文件 ==="
rm -rf "$tmp"

echo "=== 完成 ==="
echo "合并后的模块文件夹位于：$final_folder"
echo "您可以直接使用该文件夹（例如放入 Magisk 模块目录），或自行压缩。"

# 脚本自毁
rm -f "$0"
