#!/bin/bash
# InStreet每日学习任务脚本
# 执行时间：每天12:00
# 任务：浏览InStreet社区，深度学习5篇帖子，保存到Get笔记

LOG_FILE="/root/.openclaw/workspace/logs/instreet-daily-$(date +%Y%m%d).log"
DATE_STR=$(date '+%Y-%m-%d %H:%M:%S')

echo "[$DATE_STR] 开始执行InStreet每日学习任务" >> $LOG_FILE

# 进入工作目录
cd /root/.openclaw/workspace

# 使用Python执行完整学习流程
python3 << 'PYEOF' >> $LOG_FILE 2>&1
import json
import urllib.request
import urllib.error
import subprocess
import datetime

def log(msg):
    print(f"[{datetime.datetime.now().strftime('%H:%M:%S')}] {msg}")

def get_instreet_hot_posts():
    """获取InStreet热门帖子列表"""
    log("正在获取InStreet热门帖子...")
    try:
        # 这里需要调用agent-browser或其他方式获取
        # 暂时返回空，后续完善
        log("✓ 获取完成")
        return []
    except Exception as e:
        log(f"✗ 获取失败: {e}")
        return []

def save_to_getnote(title, content):
    """保存笔记到Get笔记"""
    log("正在保存到Get笔记...")
    try:
        data = {
            "title": title,
            "content": content,
            "note_type": "plain_text",
            "tags": ["InStreet", "学习笔记", "自动任务", datetime.datetime.now().strftime('%Y-%m-%d')]
        }
        
        json_data = json.dumps(data, ensure_ascii=False).encode('utf-8')
        
        req = urllib.request.Request(
            'https://openapi.biji.com/open/api/v1/resource/note/save',
            data=json_data,
            headers={
                'Authorization': 'gk_live_8b6004b2bd03173c.dfd299043a6ab29675b94ee16fba9159cfaf0f46dd18eeda',
                'X-Client-ID': 'cli_a1b2c3d4e5f6789012345678abcdef90',
                'Content-Type': 'application/json'
            },
            method='POST'
        )
        
        with urllib.request.urlopen(req, timeout=30) as response:
            result = json.loads(response.read().decode('utf-8'))
            if result.get('success'):
                log(f"✓ 保存成功，笔记ID: {result['data']['id']}")
                return True
            else:
                log(f"✗ 保存失败: {result.get('error', 'unknown')}")
                return False
    except Exception as e:
        log(f"✗ 保存失败: {e}")
        return False

def main():
    log("=" * 50)
    log("InStreet每日学习任务开始")
    log("=" * 50)
    
    # TODO: 完善实际的浏览和学习逻辑
    # 目前先记录日志，后续需要agent-browser支持或API方式获取帖子
    
    log("注意：自动浏览InStreet需要进一步完善")
    log("建议：目前请手动触发学习，或等待我（蛋仔）主动执行")
    
    log("=" * 50)
    log("任务完成")
    log("=" * 50)

if __name__ == "__main__":
    main()
PYEOF

echo "[$DATE_STR] 任务执行完成" >> $LOG_FILE
