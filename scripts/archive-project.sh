#!/bin/bash
# 项目归档脚本
# 项目完成后执行：压缩 → GitHub备份 → 本地归档

PROJECT_NAME=$1
PROJECT_DIR="/root/.openclaw/workspace/core/projects/${PROJECT_NAME}"
ARCHIVE_DIR="/root/.openclaw/workspace/archive/projects"
DATE_STR=$(date +%Y-%m-%d)
REPO_URL="https://github.com/pmyhuiyi110731-gif/openclaw-logs-backup.git"
REPO_DIR="/tmp/openclaw-project-backup-repo"

if [ -z "$PROJECT_NAME" ]; then
    echo "用法: ./archive-project.sh <项目名称>"
    echo "示例: ./archive-project.sh pickleball"
    exit 1
fi

if [ ! -d "$PROJECT_DIR" ]; then
    echo "错误: 项目目录不存在: $PROJECT_DIR"
    exit 1
fi

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 开始归档项目: $PROJECT_NAME"

# 1. 创建归档目录
mkdir -p "$ARCHIVE_DIR"

# 2. 压缩项目
ARCHIVE_FILE="${ARCHIVE_DIR}/${PROJECT_NAME}-${DATE_STR}.tar.gz"
tar -czf "$ARCHIVE_FILE" -C "$(dirname $PROJECT_DIR)" "$(basename $PROJECT_DIR)"
echo "  ✓ 项目已压缩: $ARCHIVE_FILE"

# 3. 备份到GitHub
echo "  → 开始GitHub备份..."

# 克隆或更新仓库
if [ -d "$REPO_DIR/.git" ]; then
    cd "$REPO_DIR" && git pull origin main 2>/dev/null || git pull origin master 2>/dev/null
else
    rm -rf "$REPO_DIR"
    git clone "$REPO_URL" "$REPO_DIR"
fi

# 创建项目归档目录
mkdir -p "$REPO_DIR/projects/${PROJECT_NAME}"
cp "$ARCHIVE_FILE" "$REPO_DIR/projects/${PROJECT_NAME}/"

# 提交到GitHub
cd "$REPO_DIR"
git add .
git commit -m "项目归档: ${PROJECT_NAME} (${DATE_STR})" 2>/dev/null || echo "  - 无新内容"
git push origin HEAD 2>&1 | grep -q "Everything up-to-date" && echo "  - 已是最新" || echo "  ✓ 已推送到GitHub"

echo "  ✓ GitHub备份完成: projects/${PROJECT_NAME}/"

# 4. 删除原目录（小宇确认后执行）
# rm -rf "$PROJECT_DIR"
# echo "  ✓ 原目录已删除"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] 归档完成"
echo ""
echo "📦 归档位置:"
echo "  本地: $ARCHIVE_FILE"
echo "  GitHub: https://github.com/pmyhuiyi110731-gif/openclaw-logs-backup/tree/main/projects/${PROJECT_NAME}"
echo ""
echo "⚠️  注意：原目录未删除，需小宇确认后手动删除"
echo "   或执行: rm -rf $PROJECT_DIR"
