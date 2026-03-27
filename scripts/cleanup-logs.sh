#!/bin/bash
# 日志清理脚本 - 轻量服务器适配
# 执行时间：每日 23:00（通过 HEARTBEAT.md 触发）

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 开始日志清理"

# 1. 清理 /tmp/openclaw/ - 系统日志，保留7天
TMP_COUNT=$(find /tmp/openclaw/ -name "openclaw-*.log" -mtime +7 2>/dev/null | wc -l)
if [ $TMP_COUNT -gt 0 ]; then
    find /tmp/openclaw/ -name "openclaw-*.log" -mtime +7 -delete
    echo "  ✓ 已清理 /tmp/openclaw/ ${TMP_COUNT} 个过期日志文件（>7天）"
else
    echo "  - /tmp/openclaw/ 无过期日志"
fi

# 2. 清理 workspace/logs/ - 业务日志，保留30天
LOGS_DIR="/root/.openclaw/workspace/logs"
if [ -d "$LOGS_DIR" ]; then
    LOGS_COUNT=$(find "$LOGS_DIR" -name "*.log" -mtime +30 2>/dev/null | wc -l)
    if [ $LOGS_COUNT -gt 0 ]; then
        find "$LOGS_DIR" -name "*.log" -mtime +30 -delete
        echo "  ✓ 已清理 workspace/logs/ ${LOGS_COUNT} 个过期日志文件（>30天）"
    else
        echo "  - workspace/logs/ 无过期日志"
    fi
else
    echo "  - workspace/logs/ 目录不存在"
fi

# 3. 显示当前日志占用情况
echo ""
echo "当前日志占用："
du -sh /tmp/openclaw/ 2>/dev/null | awk '{print "  /tmp/openclaw/: " $1}'
du -sh "$LOGS_DIR" 2>/dev/null | awk '{print "  workspace/logs/: " $1}'

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 日志清理完成"
