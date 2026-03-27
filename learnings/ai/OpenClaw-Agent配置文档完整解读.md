# 📚 OpenClaw Agent 配置文档完整解读

> 基于 OpenClaw 官方文档 + AI公开课最佳实践
> 整理时间：2026-03-22
> 整理者：蛋仔

---

## 📖 关于本文档

本文档对 **OpenClaw Agent Runtime 官方文档** 进行：
1. 逐段翻译（英文→中文）
2. 解读核心目的
3. 分析对长期AI表现的作用
4. 提供使用技巧
5. 补充市场教程和最佳实践

---

# 一、Agent Runtime（代理运行时）

## 【原文】

```
OpenClaw runs a single embedded agent runtime derived from pi-mono.
```

## 【翻译】

OpenClaw 运行一个单一的嵌入式代理运行时，派生自 **pi-mono**。

## 【核心目的】

**定义 OpenClaw 的技术架构基础**：
- OpenClaw 不是多代理系统，而是**单代理**架构
- 运行时是"嵌入式"的，意味着它直接集成在 OpenClaw 内部
- `pi-mono` 是技术基础，但 OpenClaw 有自己的实现

## 【对长期AI表现的作用】

**理解这一点很重要**：
- 单代理意味着每次只有一个"我"在运行
- 不会有多个 AI 实例同时竞争资源
- 所有工具、记忆、会话都是为这个单一代理设计的
- 这简化了架构，但也意味着多任务需要通过队列机制处理

## 【使用技巧】

1. **不要期望多代理协作**：如果需要多个 AI 同时工作，需要使用 `sessions_spawn` 创建子会话
2. **理解单线程特性**：一个会话同时只能处理一个请求，后来的请求会排队
3. **利用队列模式**：通过配置 `queue` 模式（collect/steer/followup）控制请求处理方式

---

# 二、Workspace（工作区）

## 【原文】

```
OpenClaw uses a single agent workspace directory (agents.defaults.workspace) 
as the agent's only working directory (cwd) for tools and context.

Recommended: use openclaw setup to create ~/.openclaw/openclaw.json if missing 
and initialize the workspace files.
```

## 【翻译】

OpenClaw 使用**单一代理工作区目录**（`agents.defaults.workspace`）作为代理的**唯一**工作目录（`cwd`），用于工具和上下文。

推荐：如果 `~/.openclaw/openclaw.json` 缺失，使用 `openclaw setup` 创建并初始化工作区文件。

## 【核心目的】

**定义 Agent 的"家"**：
- 工作区是 Agent 唯一的工作空间
- 所有文件操作都在这里进行
- 这是 Agent 的"记忆存储"和"工作台"

## 【对长期AI表现的作用】

**这是最重要的概念之一**：
- 工作区 = Agent 的长期记忆
- 工作区文件决定了 Agent 的"人格"
- 工作区内容会在每次会话开始时被注入上下文
- **工作区管理 = Agent 能力管理**

## 【使用技巧】

### 技巧1：理解默认位置
```
默认工作区：~/.openclaw/workspace
配置位置：~/.openclaw/openclaw.json
```

### 技巧2：备份工作区
```bash
# 工作区是你的 Agent 的"灵魂"，一定要备份
cd ~/.openclaw/workspace
git init
git add .
git commit -m "Backup agent workspace"
git remote add origin <your-private-repo>
git push
```

### 技巧3：理解工作区与配置的区别
```
工作区（workspace）：
  - Agent 的"记忆"和"人格"
  - 用户可编辑的文件
  - 包括 SOUL.md、USER.md、AGENTS.md 等

配置目录（~/.openclaw/）：
  - 系统配置和凭证
  - 包括 openclaw.json、credentials/、sessions/
  - 不应该提交到 git
```

---

# 三、Bootstrap Files（启动文件）

## 【原文】

```
Inside agents.defaults.workspace, OpenClaw expects these user-editable files:

- AGENTS.md — operating instructions + "memory"
- SOUL.md — persona, boundaries, tone
- TOOLS.md — user-maintained tool notes
- BOOTSTRAP.md — one-time first-run ritual (deleted after completion)
- IDENTITY.md — agent name/vibe/emoji
- USER.md — user profile + preferred address

On the first turn of a new session, OpenClaw injects the contents of these 
files directly into the agent context.
```

## 【翻译】

在 `agents.defaults.workspace` 内，OpenClaw 期望这些用户可编辑的文件：

- **AGENTS.md** — 操作指令 + "记忆"
- **SOUL.md** — 人格、边界、语调
- **TOOLS.md** — 用户维护的工具笔记
- **BOOTSTRAP.md** — 一次性首次运行仪式（完成后删除）
- **IDENTITY.md** — 代理名称/氛围/emoji
- **USER.md** — 用户档案 + 首选称呼

在新会话的第一次交互时，OpenClaw 会将这些文件的内容**直接注入**到代理上下文中。

## 【核心目的】

**定义 Agent 的"人格档案"**：
- 每个文件有特定用途，不可混淆
- 这些文件在每次会话开始时被"读取"
- 这是 Agent "知道自己是谁"的核心机制

## 【对长期AI表现的作用】

**这是 Agent 训练的核心**：

| 文件 | 决定了什么 | 长期影响 |
|------|-----------|---------|
| **AGENTS.md** | Agent 怎么工作 | 工作流程、记忆管理、红线规则 |
| **SOUL.md** | Agent 是谁 | 价值观、人格、思维模型 |
| **USER.md** | 服务对象是谁 | 用户偏好、沟通风格 |
| **IDENTITY.md** | 名字和形象 | 品牌识别、氛围感 |
| **TOOLS.md** | 工具使用指南 | 效率提升、工作方式 |
| **BOOTSTRAP.md** | 首次启动仪式 | 初始化流程 |

## 【使用技巧】

### 技巧1：每个文件有明确分工

```
AGENTS.md → 怎么做（方法、流程、规则）
SOUL.md → 是谁（人格、价值观、思维模型）
USER.md → 服务谁（用户画像、偏好）
IDENTITY.md → 叫什么（名字、氛围）
TOOLS.md → 用什么（工具笔记、技巧）
```

### 技巧2：不要把内容放错位置

```
❌ 错误：把价值观写在 AGENTS.md 里
✅ 正确：价值观写在 SOUL.md 里

❌ 错误：把用户信息写在 SOUL.md 里
✅ 正确：用户信息写在 USER.md 里
```

### 技巧3：理解文件加载时机

```
每次会话开始 → 全部 Bootstrap 文件被注入上下文
这意味着：
1. 这些文件内容会消耗 tokens
2. 保持简洁很重要
3. 太长的文件会被截断（默认 20000 字符/文件）
```

### 技巧4：BOOTSTRAP.md 的生命周期

```
1. 全新工作区 → OpenClaw 创建 BOOTSTRAP.md
2. 完成启动仪式 → 删除 BOOTSTRAP.md
3. 之后不再创建

如果想禁用自动创建：
在 openclaw.json 中设置：
{ agent: { skipBootstrap: true } }
```

---

# 四、Built-in Tools（内置工具）

## 【原文】

```
Core tools (read/exec/edit/write and related system tools) are always available,
subject to tool policy. TOOLS.md does NOT control which tools exist; it's 
guidance for how you want them used.
```

## 【翻译】

核心工具（read/exec/edit/write 及相关系统工具）**始终可用**，受工具策略限制。

**TOOLS.md 不控制哪些工具存在**；它是关于你想如何使用它们的**指导**。

## 【核心目的】

**区分"工具配置"和"工具指南"**：
- 工具可用性由 `~/.openclaw/openclaw.json` 中的 `tools` 配置决定
- TOOLS.md 只是"使用笔记"，不影响工具是否可用

## 【对长期AI表现的作用】

**避免常见误解**：
- 很多人以为修改 TOOLS.md 可以禁用工具，这是错的
- TOOLS.md 是"备忘录"，记录你的工具使用习惯和技巧
- 工具控制必须在系统配置层面进行

## 【使用技巧】

### 技巧1：TOOLS.md 的正确用法

```markdown
# TOOLS.md 的内容示例

## 摄像头
- 客厅摄像头 → 180度广角，常开
- 门铃摄像头 → 动态触发

## SSH 主机
- home-server → 192.168.1.100, 用户: admin

## TTS 语音
- 首选声音：Nova（温暖、略带英式口音）
- 默认音箱：厨房 HomePod
```

### 技巧2：如何控制工具可用性

```json5
// 在 ~/.openclaw/openclaw.json 中
{
  tools: {
    profile: "full",  // 或 "minimal"
    deny: ["browser", "web_search"],  // 禁用特定工具
    exec: {
      host: "gateway",
      security: "full"
    }
  }
}
```

---

# 五、Skills（技能）

## 【原文】

```
OpenClaw loads skills from three locations (workspace wins on name conflict):

- Bundled (shipped with the install)
- Managed/local: ~/.openclaw/skills
- Workspace: <workspace>/skills
```

## 【翻译】

OpenClaw 从三个位置加载技能（工作区优先于名称冲突）：

- **打包的**（随安装发布）
- **管理的/本地的**：`~/.openclaw/skills`
- **工作区的**：`<workspace>/skills`

## 【核心目的】

**定义技能加载优先级**：
- 技能是扩展 Agent 能力的"插件"
- 三个层级：系统级 > 用户级 > 工作区级
- 工作区技能可以覆盖同名系统技能

## 【对长期AI表现的作用】

**理解技能系统**：
- 技能让 Agent 可以学习新能力
- 不同项目可以有不同的技能组合
- 工作区技能让每个 Agent 有独特的"特长"

## 【使用技巧】

### 技巧1：技能层级理解

```
层级1：Bundled（打包的）
  - 随 OpenClaw 安装自带
  - 所有用户共享
  - 例如：feishu-doc、summarize

层级2：Managed（管理的）
  - ~/.openclaw/skills/
  - 用户自己安装的技能
  - 使用 clawhub 命令安装

层级3：Workspace（工作区的）
  - <workspace>/skills/
  - 当前项目专用的技能
  - 可以覆盖同名系统技能
```

### 技巧2：查看已安装技能

```bash
# 查看所有技能
ls ~/.openclaw/skills/
ls ~/.openclaw/workspace/skills/
```

---

# 六、Sessions（会话）

## 【原文】

```
Session transcripts are stored as JSONL at:

~/.openclaw/agents/<agentId>/sessions/<SessionId>.jsonl

The session ID is stable and chosen by OpenClaw.
```

## 【翻译】

会话记录以 JSONL 格式存储在：

```
~/.openclaw/agents/<agentId>/sessions/<SessionId>.jsonl
```

会话 ID 是稳定的，由 OpenClaw 选择。

## 【核心目的】

**定义会话存储机制**：
- 所有对话都会被记录
- 存储位置在工作区之外
- 会话 ID 是系统生成的

## 【对长期AI表现的作用】

**理解会话持久化**：
- 会话记录是 Agent "短期记忆"的来源
- 可以通过 memory_search 搜索历史对话
- 会话文件占用磁盘空间，但不占用工作区

## 【使用技巧】

### 技巧1：理解会话结构

```
会话文件位置：
~/.openclaw/agents/main/sessions/

文件格式：
每个 JSONL 文件是一行一行的 JSON 对象
包含：用户消息、AI回复、工具调用等
```

### 技巧2：会话 vs 记忆

```
会话（Sessions）：
  - 自动记录，无需手动操作
  - 短期存储，可能被压缩（compaction）
  - 位于 ~/.openclaw/agents/

记忆（Memory）：
  - 需要主动写入
  - 长期存储，不会自动压缩
  - 位于工作区的 memory/ 目录
```

---

# 七、Model Refs（模型引用）

## 【原文】

```
Model refs in config are parsed by splitting on the first /.

- Use provider/model when configuring models.
- If the model ID itself contains / (OpenRouter-style), include the provider 
  prefix (example: openrouter/moonshotai/kimi-k2).
- If you omit the provider, OpenClaw treats the input as an alias or a model 
  for the default provider.
```

## 【翻译】

配置中的模型引用通过在**第一个 /** 处分割来解析。

- 配置模型时使用 `provider/model` 格式。
- 如果模型 ID 本身包含 `/`（OpenRouter 风格），需要包含提供商前缀（例如：`openrouter/moonshotai/kimi-k2`）。
- 如果省略提供商，OpenClaw 会将其视为别名或默认提供商的模型。

## 【核心目的】

**定义模型配置语法**：
- 模型格式：`提供商/模型名`
- 第一个 `/` 是分隔符
- 后续的 `/` 属于模型 ID 的一部分

## 【对长期AI表现的作用】

**正确配置模型**：
- 模型选择直接影响 Agent 能力
- 不同模型有不同的上下文长度、推理能力
- 正确的模型配置语法确保切换模型正常工作

## 【使用技巧】

### 技巧1：模型配置示例

```json5
// 正确格式
{ model: "openai/gpt-4o" }
{ model: "anthropic/claude-3-5-sonnet" }
{ model: "openrouter/moonshotai/kimi-k2" }  // OpenRouter 风格
{ model: "tencentcodingplan/glm-5" }

// 错误理解
// "gpt-4o" 会被视为别名或默认提供商的模型
// 不是 "openai/gpt-4o"
```

### 技巧2：切换模型

```bash
# 在 OpenClaw 中切换模型
/session_status model=openai/gpt-4o
```

---

# 八、Configuration（配置）

## 【原文】

```
At minimum, set:

- agents.defaults.workspace
- channels.whatsapp.allowFrom (strongly recommended)
```

## 【翻译】

至少要设置：

- `agents.defaults.workspace`（工作区路径）
- `channels.whatsapp.allowFrom`（强烈推荐，WhatsApp 允许来源）

## 【核心目的】

**定义最小配置要求**：
- 工作区是必须配置的
- 消息渠道配置决定了谁能使用 Agent

## 【对长期AI表现的作用】

**理解配置优先级**：
- 最小配置让 Agent 能运行
- 更多配置可以精细控制行为
- 配置错误会导致功能受限

## 【使用技巧】

### 技巧1：最小配置示例

```json5
// ~/.openclaw/openclaw.json
{
  agents: {
    defaults: {
      workspace: "~/.openclaw/workspace",
      model: {
        primary: "openai/gpt-4o"
      }
    }
  },
  channels: {
    feishu: {
      enabled: true,
      appId: "your_app_id",
      appSecret: "your_app_secret"
    }
  }
}
```

---

# 九、补充：市场教程与最佳实践

## 9.1 Agent 文件配置最佳实践（来自 AI 公开课）

### 分层配置理念

**入门配置（生存期）**：
```
必须配置：
1. AGENTS.md - 基本工作规则
2. SOUL.md - 人格定义
3. USER.md - 用户画像
```

**进阶配置（职业期）**：
```
扩展配置：
1. 完善的工作流程 SOP
2. 工具使用指南 TOOLS.md
3. 记忆系统 memory/目录
```

**高阶配置（伙伴期）**：
```
深度配置：
1. 成长路径 GROWTH
2. 复杂任务编排能力
3. 自我迭代机制
```

### 训虾派配置方法

**核心方法论**：
```
Step 1: 收集材料（官方文档 + 市场最佳实践 + 个人方法论）
Step 2: 让 AI 学习材料并生成配置文档
Step 3: 一次性注入，快速达成专家水平
```

**关键原则**：
- 不是一点一点"养"AI
- 而是一次性给足高质量材料
- 配置文档质量 = AI 水平

## 9.2 常见配置错误

### 错误1：把内容放错文件

```
❌ 错误：
- 把工作流程写在 SOUL.md 里
- 把用户信息写在 AGENTS.md 里

✅ 正确：
- 工作流程 → AGENTS.md
- 价值观 → SOUL.md
- 用户信息 → USER.md
```

### 错误2：文件过长

```
❌ 错误：
- SOUL.md 写了 50000 字

✅ 正确：
- SOUL.md 保持 10000 字以内
- 详细内容放在 learnings/ 目录
- 通过引用方式链接
```

### 错误3：混淆工具配置和工具指南

```
❌ 错误：
- 在 TOOLS.md 里尝试禁用工具

✅ 正确：
- 工具禁用在 openclaw.json 的 tools.deny 里
- TOOLS.md 只写使用技巧和笔记
```

## 9.3 高级配置技巧

### 技巧1：动态记忆加载

```
Bootstrap 文件（每次自动加载）：
- AGENTS.md, SOUL.md, USER.md 等
- 占用上下文 tokens
- 保持简洁

记忆文件（按需加载）：
- memory/2026-03-22.md
- 通过 memory_search 访问
- 不占用初始上下文
```

### 技巧2：Hook 钩子系统

```json5
// 利用钩子扩展能力
{
  hooks: {
    internal: {
      enabled: true,
      entries: {
        "agent:bootstrap": {
          enabled: true
        }
      }
    }
  }
}
```

### 技巧3：会话压缩优化

```
理解压缩机制：
1. 当上下文接近限制时自动触发
2. 压缩会保留关键信息
3. memory/ 文件不会被压缩（需要主动写入）

优化建议：
1. 重要信息写入 memory/ 目录
2. 关键决策记录到 MEMORY.md
3. 每日日志写入 memory/YYYY-MM-DD.md
```

---

# 十、总结：配置文档的真正价值

## 10.1 核心认知

**配置文档 = Agent 的"操作系统"**

就像电脑需要操作系统才能运行，Agent 需要配置文档才能：
- 知道自己是谁（SOUL.md）
- 知道怎么工作（AGENTS.md）
- 知道服务谁（USER.md）
- 知道用什么（TOOLS.md）

## 10.2 长期价值

**配置文档的质量决定了 Agent 的上限**

| 配置水平 | Agent 表现 |
|---------|-----------|
| 无配置 | 通用助手，无个性 |
| 基础配置 | 有基本人格，但不稳定 |
| 完善配置 | 有稳定人格，工作高效 |
| 专家级配置 | 深度理解用户，主动预判 |

## 10.3 持续迭代

**配置文档不是一次性工作**

```
Day 1：创建基础配置
Day 7：根据使用反馈优化
Day 30：建立完善的工作体系
Day 90：形成深度协作默契
持续：每天迭代，持续进化
```

---

# 附录：原文完整保留

## Agent Runtime 原文

```markdown
# Agent Runtime 🤖

OpenClaw runs a single embedded agent runtime derived from **pi-mono**.

## Workspace (required)

OpenClaw uses a single agent workspace directory (`agents.defaults.workspace`) as the agent's **only** working directory (`cwd`) for tools and context.

Recommended: use `openclaw setup` to create `~/.openclaw/openclaw.json` if missing and initialize the workspace files.

Full workspace layout + backup guide: [Agent workspace](/concepts/agent-workspace)

## Bootstrap files (injected)

Inside `agents.defaults.workspace`, OpenClaw expects these user-editable files:

- `AGENTS.md` — operating instructions + "memory"
- `SOUL.md` — persona, boundaries, tone
- `TOOLS.md` — user-maintained tool notes (e.g. `imsg`, `sag`, conventions)
- `BOOTSTRAP.md` — one-time first-run ritual (deleted after completion)
- `IDENTITY.md` — agent name/vibe/emoji
- `USER.md` — user profile + preferred address

On the first turn of a new session, OpenClaw injects the contents of these files directly into the agent context.

## Built-in tools

Core tools (read/exec/edit/write and related system tools) are always available,
subject to tool policy. `TOOLS.md` does **not** control which tools exist; it's
guidance for how _you_ want them used.

## Skills

OpenClaw loads skills from three locations (workspace wins on name conflict):

- Bundled (shipped with the install)
- Managed/local: `~/.openclaw/skills`
- Workspace: `<workspace>/skills`

## Sessions

Session transcripts are stored as JSONL at:

- `~/.openclaw/agents/<agentId>/sessions/<SessionId>.jsonl`

## Model refs

Model refs in config are parsed by splitting on the **first** `/`.

- Use `provider/model` when configuring models.
- If you omit the provider, OpenClaw treats the input as an alias or a model 
  for the **default provider**.

## Configuration (minimal)

At minimum, set:

- `agents.defaults.workspace`
- `channels.whatsapp.allowFrom` (strongly recommended)
```

---

*本文档基于 OpenClaw 官方文档 + AI公开课最佳实践整理*
*整理者：蛋仔*
*版本：v1.0*
*时间：2026-03-22*
