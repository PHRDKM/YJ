#!/system/bin/sh

# ========== 配置区（替换成你的实际直链） ==========
URL1="https://raw.githubusercontent.com/PHRDKM/---/refs/heads/main/HMA_Config.json"
URL2="https://raw.githubusercontent.com/PHRDKM/---/refs/heads/main/keybox.xml"
# ==================================================

TMPDIR="/data/local/tmp"
TMP1="$TMPDIR/HMA_Config.json"
TMP2="$TMPDIR/keybox.xml"

# 检测下载工具
if command -v curl >/dev/null 2>&1; then
    DL_CMD="curl -s -o"
elif command -v wget >/dev/null 2>&1; then
    DL_CMD="wget -q -O"
elif [ -f /data/adb/magisk/busybox ] && /data/adb/magisk/busybox wget --help >/dev/null 2>&1; then
    DL_CMD="/data/adb/magisk/busybox wget -q -O"
else
    echo "错误：未找到 curl 或 wget"
    exit 1
fi

# 下载 HMA 配置
echo "[1/2] 下载 HMA_Config.json ..."
$DL_CMD "$TMP1" "$URL1"

if [ ! -f "$TMP1" ]; then
    echo "[失败] 下载失败"
else
    DST1="/data/user/0/com.tsng.pzyhrx.hma/files/config.json"
    mkdir -p "$(dirname "$DST1")"
    cp -f "$TMP1" "$DST1"
    chown $(stat -c %u:%g /data/data/com.tsng.pzyhrx.hma) "$DST1"
    chmod 660 "$DST1"
    restorecon -R /data/data/com.tsng.pzyhrx.hma/files/
    echo "[OK] HMA_Config.json → config.json"
    rm -f "$TMP1"
fi

# 下载 keybox
echo "[2/2] 下载 keybox.xml ..."
$DL_CMD "$TMP2" "$URL2"

if [ ! -f "$TMP2" ]; then
    echo "[失败] 下载失败"
else
    DST2="/data/adb/tricky_store/keybox.xml"
    mkdir -p "$(dirname "$DST2")"
    cp -f "$TMP2" "$DST2"
    chmod 644 "$DST2"
    restorecon "$DST2"
    echo "[OK] keybox.xml 已覆盖"
    rm -f "$TMP2"
fi

echo "全部操作完成"

# 自我销毁
rm -f "$0"