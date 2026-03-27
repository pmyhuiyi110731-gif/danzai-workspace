#!/bin/bash
# 日志备份脚本 - 每3天执行
# 备份到GitHub + 本地归档

REPO_URL="https://github.com/pmyhuiyi110731-gif/openclaw-logs-backup.git"
BACKUP_DIR="/tmp/openclaw-backup-$(date +%Y%m%d)"
REPO_DIR="/tmp/openclaw-logs-backup-repo"
DATE_STR=$(date +%Y-%m-%d)

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 开始日志备份"

# 1. 准备备份内容
mkdir -p "$BACKUP_DIR"

# 复制日志
if [ -d "/tmp/openclaw" ]; then
    cp -r /tmp/openclaw "$BACKUP_DIR/"
    echo "  ✓ 复制 /tmp/openclaw/"
fi

if [ -d "/root/.openclaw/workspace/logs" ]; then
    cp -r /root/.openclaw/workspace/logs "$BACKUP_DIR/"
    echo "  ✓ 复制 workspace/logs/"
fi

# 复制周/月总结（匹配 *-weekly.md 和 *-monthly.md）
mkdir -p "$BACKUP_DIR/summaries"
find /root/.openclaw/workspace/memory -name "*-weekly.md" -o -name "*-monthly.md" 2>/dev/null | while read file; do
    cp "$file" "$BACKUP_DIR/summaries/"
    echo "  ✓ 复制总结文件: $(basename $file)"
done

# 2. 克隆或更新GitHub仓库
if [ -d "$REPO_DIR/.git" ]; then
    cd "$REPO_DIR" && git pull origin main 2>/dev/null || git pull origin master 2>/dev/null
else
    rm -rf "$REPO_DIR"
    git clone "$REPO_URL" "$REPO_DIR"
fi

# 3. 创建日期目录并复制
mkdir -p "$REPO_DIR/$DATE_STR"
cp -r "$BACKUP_DIR"/* "$REPO_DIR/$DATE_STR/"

# 4. 提交到GitHub
cd "$REPO_DIR"
git add .
git commit -m "日志备份: $DATE_STR" 2>/dev/null || echo "  - 无新内容需要提交"
git push origin HEAD 2>&1 | grep -q "Everything up-to-date" && echo "  - 已是最新" || echo "  ✓ 推送到GitHub"

# 5. 本地归档
ARCHIVE_FILE="/root/.openclaw/workspace/archive/logs/logs-$DATE_STR.tar.gz"
tar -czf "$ARCHIVE_FILE" -C "$BACKUP_DIR" .
echo "  ✓ 本地归档: $ARCHIVE_FILE"

# 6. 清理临时文件
rm -rf "$BACKUP_DIR"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 备份完成"
echo "  GitHub: https://github.com/pmyhuiyi110731-gif/openclaw-logs-backup/tree/main/$DATE_STR"
