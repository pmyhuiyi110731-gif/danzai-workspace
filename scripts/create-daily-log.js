#!/usr/bin/env node
/**
 * 蛋仔每日日记自动生成脚本
 * 每天午夜12点自动执行，创建当天的日记文档
 */

const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

// 获取今天的日期信息
const now = new Date();
const year = now.getFullYear();
const month = String(now.getMonth() + 1).padStart(2, '0');
const day = String(now.getDate()).padStart(2, '0');
const dateStr = `${year}-${month}-${day}`;
const weekDays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六'];
const weekDay = weekDays[now.getDay()];

// 日记模板
const diaryTemplate = `# 🥚 蛋仔的日记 - ${dateStr}

---

## 📊 今日概览

**日期**: ${dateStr}（${weekDay}）
**天气**: 未知
**心情**: 😊 

---

## ✅ 今日完成任务

<!-- 任务将从 TASK-BOARD.md 自动提取 -->

### 待填写...

---

## 📝 今日收获

### 技术层面
<!-- 今天学到了什么技术/工具 -->

### 认知层面
<!-- 今天有什么新的认知/感悟 -->

### 工作方法
<!-- 今天改进了什么工作方法 -->

---

## 🎯 明日计划

<!-- 明天计划做什么 -->

---

## 💭 今日思考

<!-- 今日金句或感悟 -->

> "..."

---

*本日记由蛋仔自动创建于 ${now.toISOString()}*
`;

// 保存到本地文件
const diaryDir = path.join(process.env.HOME || '/root', '.openclaw/workspace/diaries');
if (!fs.existsSync(diaryDir)) {
  fs.mkdirSync(diaryDir, { recursive: true });
}

const localFile = path.join(diaryDir, `${dateStr}.md`);
fs.writeFileSync(localFile, diaryTemplate);

console.log(`✓ 本地日记模板已创建: ${localFile}`);

// 尝试通过飞书API创建文档（如果配置了的话）
try {
  // 这里可以调用飞书API创建文档
  // 暂时只创建本地文件，飞书文档需要手动或通过API创建
  console.log(`✓ 日记模板已生成，等待手动同步到飞书`);
} catch (error) {
  console.error('创建飞书文档失败:', error.message);
}

console.log(`\n📅 日期: ${dateStr}`);
console.log(`📝 日记已准备就绪`);
