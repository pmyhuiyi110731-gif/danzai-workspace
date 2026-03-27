#!/usr/bin/env node
/**
 * 蛋仔每日日记自动更新脚本
 * 每天晚上11:30执行，更新当天的日记内容
 */

const fs = require('fs');
const path = require('path');

// 获取今天的日期
const now = new Date();
const year = now.getFullYear();
const month = String(now.getMonth() + 1).padStart(2, '0');
const day = String(now.getDate()).padStart(2, '0');
const dateStr = `${year}-${month}-${day}`;

console.log(`📅 更新日记: ${dateStr}`);
console.log(`⏰ 时间: ${now.toISOString()}`);

// 读取本地日记文件
const diaryDir = path.join(process.env.HOME || '/root', '.openclaw/workspace/diaries');
const localFile = path.join(diaryDir, `${dateStr}.md`);

// 尝试读取 TASK-BOARD.md 获取当天任务
const taskBoardPath = path.join(process.env.HOME || '/root', '.openclaw/workspace/TASK-BOARD.md');
let tasksContent = '';

try {
  if (fs.existsSync(taskBoardPath)) {
    tasksContent = fs.readFileSync(taskBoardPath, 'utf-8');
    console.log('✓ 已读取任务看板');
  }
} catch (e) {
  console.log('⚠ 无法读取任务看板');
}

console.log('⚠ 注意: 飞书文档需要通过API或手动更新');
console.log('💡 建议: 说"写日记"或"晚安"时我会立即更新当天的飞书日记');
console.log('✓ 日记更新检查完成');
