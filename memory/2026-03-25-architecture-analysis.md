# 记忆系统架构优化思路分析

## 一、对新架构的理解

小宇提供的OpenClaw记忆系统管理规则，核心逻辑是：

### 1. 分层加载策略
- **启动必加载**（4个文件）：me.md + rules.md + index.md + core/prefs.md
- **按需加载**：根据对话内容动态加载项目文件或知识文件
- **不一次性加载所有**：避免token浪费

### 2. 目录结构优化
```
workspace/
├── me.md              # 我的身份（精简）
├── rules.md           # 核心规则（精简）
├── index.md           # 全局索引（目录+最近决策）
├── core/
│   ├── prefs.md       # 全局偏好
│   ├── knowledge/     # 通用知识（按主题拆分）
│   └── projects/      # 项目专属（每个项目独立目录）
│       └── {项目名}/
│           ├── prefs.md
│           └── decisions.md
├── archive/
│   ├── decisions.json # 所有决策（结构化）
│   ├── logs/          # 每日日志
│   └── summaries/     # 周期性摘要
└── temp/              # 临时文件（不持久化）
```

### 3. 关键改进点

| 当前问题 | 新架构解决方案 |
|---------|---------------|
| SOUL.md太长 | 拆分为 me.md + rules.md |
| MEMORY.md内容混杂 | index.md只保留索引，具体放core/ |
| 项目信息分散 | 每个项目独立目录，清晰隔离 |
| 决策记录无结构化 | decisions.json结构化存储 |
| 每日日记内容混杂 | logs/按日期命名，清晰归档 |
| 加载所有记忆文件 | 按需加载，节省token |

---

## 二、迁移方案

### 需要合并/拆分的文件

**当前文件 → 新架构位置**

| 当前文件 | 迁移目标 | 处理方式 |
|---------|---------|---------|
| SOUL.md | me.md + rules.md | 拆分：身份放me，规则放rules |
| USER.md | me.md | 合并到小宇画像 |
| MEMORY.md | index.md | 提取索引，详细内容移走 |
| TASK-BOARD.md | core/projects/各项目/decisions.md | 按项目拆分 |
| HEARTBEAT.md | rules.md 或 core/prefs.md | 合并 |
| SOP.md | core/prefs.md 或 rules.md | 合并 |
| AGENTS.md | rules.md | 合并 |
| memory/*.md | archive/logs/ | 迁移并改名 |
| learnings/*.md | core/knowledge/ | 迁移并按主题整理 |

### 实施步骤

1. **创建新目录结构**（保留旧文件备份）
2. **拆分SOUL.md** → me.md + rules.md
3. **合并USER.md** → me.md
4. **创建index.md**（全局索引）
5. **迁移项目信息** → core/projects/
6. **迁移学习笔记** → core/knowledge/
7. **创建decisions.json**（从TASK-BOARD提取决策）
8. **测试新架构**：验证加载流程
9. **删除/归档旧文件**

---

## 三、潜在问题与建议

### 问题1：decisions.json的维护
- JSON格式对Agent不够友好（难以直接编辑）
- **建议**：保留md格式，或提供转换脚本

### 问题2：index.md的同步
- 需要手动维护索引，容易遗漏
- **建议**：index.md只保留「最近3个决策+活跃项目列表」，详细索引自动生成

### 问题3：项目边界的模糊
- 某些内容可能同时属于多个项目
- **建议**：允许跨项目引用，在decisions.md中标注related_projects

### 问题4：知识文件的增长
- knowledge/目录可能变得庞大
- **建议**：知识文件也采用「索引+详细」两层结构

### 问题5：迁移成本
- 当前文件较多，迁移工作量大
- **建议**：分批迁移，先核心后边缘

---

## 四、我的推荐方案

基于小宇的规则，我建议采用**渐进式迁移**：

### Phase 1：核心架构（本周）
1. 创建新目录结构
2. 拆分SOUL.md → me.md + rules.md
3. 创建index.md（简化版）
4. 迁移匹克球项目 → core/projects/pickleball/

### Phase 2：知识整理（下周）
5. 整理learnings → core/knowledge/
6. 创建decisions.json（从TASK-BOARD提取）

### Phase 3：归档清理（再下周）
7. 迁移memory/*.md → archive/logs/
8. 删除/归档旧文件
9. 更新AGENTS.md中的规则说明

---

## 五、需要小宇确认的问题

1. **decisions.json格式**：是否接受JSON，还是保持Markdown？
2. **index.md详细程度**：只保留最近3条决策，还是更多？
3. **项目命名**：匹克球项目用「pickleball」还是「匹克球」？
4. **知识分类**：学习笔记按什么维度拆分（主题/时间/项目）？
5. **旧文件处理**：删除还是保留在backup/目录？

---

*分析完成，等待小宇确认*
