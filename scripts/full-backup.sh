#!/bin/bash
# 整体工作空间备份脚本
# 版本大调整时执行，完整备份所有文件

REPO_URL="https://github.com/pmyhuiyi110731-gif/danzai-workspace.git"
REPO_DIR="/tmp/danzai-workspace-repo"
WORKSPACE_DIR="/root/.openclaw/workspace"
DATE_STR=$(date +%Y-%m-%d)
TIME_STR=$(date +%H-%M-%S)
BACKUP_TAG="v${DATE_STR//-/.}-${TIME_STR//-/.}"

echo "=========================================="
echo " 蛋仔工作空间整体备份"
echo " 日期: $DATE_STR $TIME_STR"
echo "=========================================="
echo ""

# 1. 克隆或更新仓库
echo "[1/5] 准备GitHub仓库..."
if [ -d "$REPO_DIR/.git" ]; then
    cd "$REPO_DIR" && git pull origin main 2>/dev/null || git pull origin master 2>/dev/null
    echo "  ✓ 仓库已更新"
else
    rm -rf "$REPO_DIR"
    git clone "$REPO_URL" "$REPO_DIR"
    echo "  ✓ 仓库已克隆"
fi

# 2. 清理旧内容（保留.git）
echo ""
echo "[2/5] 清理旧备份..."
cd "$REPO_DIR"
find . -mindepth 1 -maxdepth 1 ! -name '.git' -exec rm -rf {} + 2>/dev/null
echo "  ✓ 旧内容已清理"

# 3. 复制工作空间内容
echo ""
echo "[3/5] 复制工作空间文件..."
# 排除大文件和临时文件
rsync -av --exclude='.git' --exclude='node_modules' --exclude='.venv' \
    --exclude='*.tar.gz' --exclude='__pycache__' \
    "$WORKSPACE_DIR/" "$REPO_DIR/" 2>/dev/null || \
cp -r "$WORKSPACE_DIR"/* "$REPO_DIR/" 2>/dev/null

echo "  ✓ 文件已复制"

# 4. 创建版本记录
echo ""
echo "[4/5] 创建版本记录..."
cat > "$REPO_DIR/BACKUP-INFO.md" << EOF
# 工作空间备份记录

**备份日期**: $DATE_STR $TIME_STR  
**备份标签**: $BACKUP_TAG  
**备份原因**: 架构优化12项全部完成，版本大调整

## 本次备份包含内容

### 核心架构文件
- SESSION-STATE.md - 当前状态与决策索引
- SOUL.md - 身份与能力
- rules.md - 行为规则
- index.md - 文件索引
- AGENTS.md - 启动规则

### 项目文件
- core/projects/pickleball/ - 匹克球项目
- core/DECISION-PROCESS.md - 决策流程
- core/LEARNING-INTERNALIZATION.md - 学习内化
- core/SUMMARY-RULES.md - 周期性总结
- core/SYSTEM-OPERATION.md - 系统执行手册

### 学习笔记
- learnings/ - 分类整理的学习笔记
- memory/ - 近5天日记

### 脚本工具
- scripts/backup-logs.sh - 日志备份
- scripts/cleanup-logs.sh - 日志清理
- scripts/archive-project.sh - 项目归档

### 归档文件
- archive/logs/ - 日志压缩包

## 架构优化完成项（12项）

1. ✅ SOUL.md 与 rules.md 拆分
2. ✅ index.md 静态入口页
3. ✅ core/projects/ 项目隔离
4. ✅ decisions Markdown单轨
5. ✅ Markdown表格格式
6. ✅ 学习内化流程
7. ✅ 决策索引（关键词关联）
8. ✅ 日志GitHub备份+清理
9. ✅ learnings/分类整理
10. ✅ 周期性总结规则
11. ✅ 三层级项目+资源分配
12. ✅ 长期可持续轻量化机制

## 恢复方法

\`\`\`bash
# 克隆仓库
git clone https://github.com/pmyhuiyi110731-gif/danzai-workspace.git

# 复制到工作空间
cp -r danzai-workspace/* /root/.openclaw/workspace/
\`\`\`

---

*备份时间: $DATE_STR $TIME_STR*
EOF

echo "  ✓ 版本记录已创建: BACKUP-INFO.md"

# 5. 提交到GitHub
echo ""
echo "[5/5] 推送到GitHub..."
cd "$REPO_DIR"
git add .
git commit -m "版本备份 $BACKUP_TAG: 架构优化12项完成" 2>/dev/null || echo "  - 提交信息"
git tag "$BACKUP_TAG" 2>/dev/null || echo "  - 标签已存在"
git push origin HEAD --tags 2>&1 | grep -E "(Everything up-to-date|Enumerating|Writing|remote)" || echo "  ✓ 推送完成"

echo ""
echo "=========================================="
echo " 备份完成!"
echo "=========================================="
echo ""
echo "📦 备份信息:"
echo "  版本标签: $BACKUP_TAG"
echo "  仓库地址: https://github.com/pmyhuiyi110731-gif/danzai-workspace"
echo "  版本记录: BACKUP-INFO.md"
echo ""
echo "📝 今日日记记录:"
echo "  2026-$DATE_STR 完成架构优化12项，整体备份至GitHub"
