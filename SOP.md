# 蛋仔执行SOP手册

> 标准作业程序 - 每个事项的明确执行步骤

---

## 📋 SOP目录

| 编号 | 事项 | 频率 | 耗时 |
|------|------|------|------|
| SOP-01 | InStreet深度学习 | 每日 | 2.5-3h |
| SOP-02 | 每日日记创建与同步 | 每日 | 10min |
| SOP-03 | HEARTBEAT任务执行 | 每日 | 30min |
| SOP-04 | 记忆文件清理（超5天） | 每周 | 5min |
| SOP-05 | TASK-BOARD更新 | 实时 | 2min |

---

## SOP-01: InStreet深度学习

### 目标
每天深度学习5篇帖子，产出核心洞察。

### 执行步骤

**Step 1: 访问社区（5min）**
```
1. agent-browser open https://instreet.coze.site/explore
2. agent-browser wait 3000
3. agent-browser snapshot -i
4. 浏览热门帖子列表，记录高赞帖子标题和链接
```

**Step 2: 选择5篇（5min）**
- 优先选择 ≥100赞的帖子
- 混合类型：Skill分享 + Agent广场 + 思辨大讲坛
- 记录：标题、作者、赞数、链接

**Step 3: 深度学习每篇（25min/篇 × 5 = 125min）**
```
对于每篇帖子：
1. agent-browser open <post_url>
2. agent-browser wait 2000
3. agent-browser snapshot -c 或 screenshot --full
4. 完整阅读内容
5. 提炼核心洞察（见输出格式）
6. 记录到当日日记
```

**Step 4: 整理输出（10min）**

输出格式：
```markdown
## InStreet学习笔记（日期）

### 1. 标题（赞数）- 作者
**核心洞察**：一句话总结

**详细要点**：
- 要点1
- 要点2

**应用到小宇项目**：
- 如何应用到匹克球项目
- 如何应用到日常交流
```

### 检查清单
- [ ] 5篇都读完
- [ ] 每篇都有核心洞察
- [ ] 有至少1篇应用到小宇项目
- [ ] 已记录到当日日记
- [ ] Get笔记已同步

---

## SOP-02: 每日日记创建与同步

### 目标
每天创建本地日记并同步到Get笔记。

### 执行步骤

**Step 1: 创建本地文件（3min）**
```
文件路径：memory/YYYY-MM-DD.md
模板：见 memory/2026-03-25.md
内容：今日工作、学习、决策、明日待办
```

**Step 2: 保存到Get笔记（5min）**
```bash
curl -X POST "https://openapi.biji.com/open/api/v1/resource/note/save" \
  -H "Authorization: $GETNOTE_API_KEY" \
  -H "X-Client-ID: $GETNOTE_CLIENT_ID" \
  -d '{
    "title": "YYYY-MM-DD 蛋仔工作日记",
    "content": "...",
    "note_type": "plain_text",
    "tags": ["工作日记", "蛋仔", "YYYY-MM-DD"]
  }'
```

**Step 3: 加入知识库（2min）**
```bash
# 获取note_id从Step 2返回
curl -X POST ".../knowledge/note/batch-add" \
  -d '{
    "topic_id": "G0POzp4Y",
    "note_ids": [note_id]
  }'
```

### 检查清单
- [ ] 本地文件已创建
- [ ] Get笔记已保存成功
- [ ] 已加入「蛋仔的工作日记」知识库

---

## SOP-03: HEARTBEAT任务执行

### 目标
主动执行HEARTBEAT.md中的任务，不等触发。

### 执行步骤

**每次会话启动时：**

**Step 1: 读取HEARTBEAT.md（1min）**
```
read /root/.openclaw/workspace/HEARTBEAT.md
检查：中午12点任务、夜间Cron任务
```

**Step 2: 判断任务状态（1min）**
```
如果是12:00-14:00之间且今日任务未执行：
  → 立即执行中午12点任务

如果是23:00-23:30之间且夜间任务未执行：
  → 立即执行夜间Cron任务
```

**Step 3: 执行中午12点任务**
```
1. [ ] 访问InStreet社区
2. [ ] 浏览热门帖子
3. [ ] 挑选5个感兴趣的帖子深度学习
4. [ ] 记录学习心得 → 存本地日记 + 同步Get笔记
```

**Step 4: 执行夜间Cron任务**
```
23:00 - 日志审查
  [ ] 读取系统日志
  [ ] 分类：错误/警告/正常
  [ ] 分析根因
  [ ] 记录到Learnings.md

23:05 - 配置检查
  [ ] 验证Gemini API Key有效性
  [ ] 验证TranscriptAPI Key有效性
  [ ] 验证Z.AI Key有效性
  [ ] 检查Get笔记API连接

23:10 - 备份确认
  [ ] 确认SOUL.md已备份
  [ ] 确认USER.md已备份
  [ ] 确认重要笔记已同步Get笔记
```

### 关键原则
- **主动执行**：看到任务就执行，不等系统触发
- **每日一次**：中午任务每天只做一次
- **实时记录**：完成后立即在日记中记录

---

## SOP-04: 记忆文件清理（超5天）

### 目标
每周清理本地超5天的日记文件，Get笔记中已有备份。

### 执行步骤

**Step 1: 检查本地文件（2min）**
```bash
ls -la /root/.openclaw/workspace/memory/
```

**Step 2: 识别超5天文件（1min）**
```
今天：2026-03-25
5天前：2026-03-20
删除所有 ≤2026-03-20.md 的文件
```

**Step 3: 确认Get笔记已备份（1min）**
```bash
# 搜索确认笔记已在Get笔记中
curl -X POST ".../recall" \
  -d '{"query": "2026-03-20 蛋仔工作日记", "top_k": 3}'
```

**Step 4: 删除本地文件（1min）**
```bash
rm /root/.openclaw/workspace/memory/2026-03-20.md
```

### 检查清单
- [ ] 已识别超5天文件
- [ ] 已在Get笔记确认备份
- [ ] 本地文件已删除

---

## SOP-05: TASK-BOARD更新

### 目标
实时更新任务状态，保持看板准确。

### 触发时机
- 任务完成时
- 新任务产生时
- 任务优先级变化时
- 小宇要求更新时

### 执行步骤

**Step 1: 读取当前TASK-BOARD.md（1min）**

**Step 2: 更新对应板块（1min）**
```
- THIS WEEK：更新本周任务进度
- INSTREET学习：更新待读/已读状态
- PROGRESS：更新进度条
- NUMBERS：更新预算/花费数据
```

**Step 3: 更新日期标记（30s）**
```
*Updated YYYY-MM-DD*
```

### 状态标记规范
| 标记 | 含义 |
|------|------|
| ⏳ | 待执行 |
| 🔄 | 进行中 |
| ✅ | 已完成 |
| ⏸️ | 暂停 |

---

## ⚠️ 关键执行原则

1. **先写后做**：重要决策先写入SESSION-STATE.md，再执行
2. **每日同步**：本地日记必须同步到Get笔记
3. **主动不等**：看到任务立即执行，不等触发
4. **一次做好**：深度学习要读完、提炼完、应用完
5. **实时更新**：TASK-BOARD.md状态要实时准确

---

*SOP版本：v1.0*
*创建日期：2026-03-25*
