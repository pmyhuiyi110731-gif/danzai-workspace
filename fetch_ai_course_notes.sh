#!/bin/bash
# 批量获取Get笔记AI公开课知识库所有笔记

API_KEY="gk_live_8b6004b2bd03173c.dfd299043a6ab29675b94ee16fba9159cfaf0f46dd18eeda"
CLIENT_ID="cli_a1b2c3d4e5f6789012345678abcdef90"
TOPIC_ID="zJKev3ZY"
OUTPUT_DIR="/root/.openclaw/workspace/learnings/getnote-ai-course"

mkdir -p "$OUTPUT_DIR"

echo "=== 获取知识库笔记列表 ==="
curl -s "https://openapi.biji.com/open/api/v1/resource/knowledge/notes?topic_id=$TOPIC_ID&page=1" \
  -H "Authorization: $API_KEY" \
  -H "X-Client-ID: $CLIENT_ID" > "$OUTPUT_DIR/notes_list.json"

echo "列表已保存到 $OUTPUT_DIR/notes_list.json"

# 提取笔记ID并获取详情
jq -r '.data.notes[] | "\(.note_id)"' "$OUTPUT_DIR/notes_list.json" | while read note_id; do
  echo "获取笔记: $note_id"
  curl -s "https://openapi.biji.com/open/api/v1/resource/note/detail?id=$note_id" \
    -H "Authorization: $API_KEY" \
    -H "X-Client-ID: $CLIENT_ID" > "$OUTPUT_DIR/note_${note_id}.json"
  sleep 1
done

echo "=== 所有笔记已下载到 $OUTPUT_DIR ==="
ls -la "$OUTPUT_DIR/"
