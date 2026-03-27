#!/bin/bash
# 整合所有AI公开课笔记为学习文档

OUTPUT_FILE="/root/.openclaw/workspace/learnings/AI公开课-完整学习笔记.md"
INPUT_DIR="/root/.openclaw/workspace/learnings/getnote-ai-course"

echo "# AI公开课知识库 - 完整学习笔记" > "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "> 来源：Get笔记 - 一堂AI公开课知识库" >> "$OUTPUT_FILE"
echo "> 整理时间：$(date '+%Y-%m-%d %H:%M')" >> "$OUTPUT_FILE"
echo "> 笔记数量：13条" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "---" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# 目录
echo "## 目录" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
counter=1
for f in $INPUT_DIR/note_*.json; do
  title=$(jq -r '.data.note.title' "$f" 2>/dev/null)
  echo "$counter. $title" >> "$OUTPUT_FILE"
  counter=$((counter + 1))
done

echo "" >> "$OUTPUT_FILE"
echo "---" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# 每条笔记内容
counter=1
for f in $INPUT_DIR/note_*.json; do
  title=$(jq -r '.data.note.title' "$f" 2>/dev/null)
  content=$(jq -r '.data.note.content' "$f" 2>/dev/null)
  tags=$(jq -r '.data.note.tags | join(", ")' "$f" 2>/dev/null)
  note_id=$(jq -r '.data.note.note_id' "$f" 2>/dev/null)
  
  echo "## $counter. $title" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
  echo "**标签**: $tags" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
  echo "$content" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
  echo "---" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
  
  echo "✓ 已处理: $title"
  counter=$((counter + 1))
done

echo "" >> "$OUTPUT_FILE"
echo "---" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "*本文档由蛋仔自动整理生成*" >> "$OUTPUT_FILE"

echo ""
echo "=== 完成 ==="
echo "输出文件: $OUTPUT_FILE"
ls -lh "$OUTPUT_FILE"
