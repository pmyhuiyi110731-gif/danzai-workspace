# Map-Reduce 并行处理详解

> 整理时间：2026-03-21
> 场景：用 Map-Reduce 处理 60 万字长文档

---

## 🎯 核心原理

**Map-Reduce** 是一种分而治之的策略：

```
大文档 → 分块 → 并行处理（Map） → 汇总（Reduce）→ 最终结果
```

### 两个阶段

| 阶段 | 操作 | 说明 |
|------|------|------|
| **Map** | 并行处理每块 | 每块独立生成摘要 |
| **Reduce** | 汇总所有结果 | 合并成最终答案 |

---

## 🔄 工作流程

```
┌─────────────────────────────────────────────────────┐
│                   60万字的书                          │
└─────────────────────────────────────────────────────┘
                         ↓ 分块
┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐
│ 块1  │ │ 块2  │ │ 块3  │ │ 块4  │ │ ...  │
└──────┘ └──────┘ └──────┘ └──────┘ └──────┘
    ↓         ↓         ↓         ↓         ↓
┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐
│摘要1 │ │摘要2 │ │摘要3 │ │摘要4 │ │ ...  │  ← Map（并行）
└──────┘ └──────┘ └──────┘ └──────┘ └──────┘
    └──────────┬──────────┘
               ↓ 汇总
         ┌──────────┐
         │ 最终摘要  │  ← Reduce
         └──────────┘
```

---

## 🆚 Map-Reduce vs Refine

LangChain 提供两种长文档处理方式：

| 对比项 | Map-Reduce | Refine |
|--------|------------|--------|
| **处理方式** | 并行 | 串行迭代 |
| **速度** | ⚡ 快（并行） | 🐢 慢（串行） |
| **跨块关联** | ❌ 弱 | ✅ 强 |
| **成本** | ✅ 可预测 | ❌ 不可预测 |
| **适用** | 大文档、快速处理 | 小文档、精细处理 |

**实测对比：**
- 120 页文档
- Map-Reduce：几分钟完成
- Refine：几小时完成

---

## 💻 实操代码

### 方式1：LangChain 原生

```python
from langchain.chains.summarize import load_summarize_chain
from langchain.chat_models import ChatOpenAI
from langchain.text_splitter import RecursiveCharacterTextSplitter

# 读取文档
with open("book.txt", "r") as f:
    text = f.read()

# 分块
splitter = RecursiveCharacterTextSplitter(
    chunk_size=4000,      # 每块大小
    chunk_overlap=200,    # 重叠部分
)
docs = splitter.create_documents([text])

# 加载模型
llm = ChatOpenAI(temperature=0, model="gpt-4")

# Map-Reduce 摘要链
chain = load_summarize_chain(
    llm, 
    chain_type="map_reduce",
    verbose=True
)

# 执行
summary = chain.run(docs)
print(summary)
```

### 方式2：自定义 Map-Reduce

```python
import concurrent.futures

def map_chunk(chunk, chunk_id):
    """Map: 处理单个块"""
    prompt = f"""请总结以下内容的核心要点：

{chunk}

输出格式：
1. 核心概念
2. 关键论点
3. 金句摘录
"""
    response = llm.invoke(prompt)
    return {"chunk_id": chunk_id, "summary": response}

def reduce_summaries(summaries):
    """Reduce: 汇总所有摘要"""
    combined = "\n\n".join([s["summary"] for s in summaries])
    prompt = f"""以下是文档各部分的摘要，请汇总成完整的总结：

{combined}
"""
    return llm.invoke(prompt)

# Map 阶段（并行）
chunks = split_text(text, chunk_size=4000)
with concurrent.futures.ThreadPoolExecutor(max_workers=5) as executor:
    summaries = list(executor.map(
        lambda x: map_chunk(x[1], x[0]), 
        enumerate(chunks)
    ))

# Reduce 阶段
final_summary = reduce_summaries(summaries)
```

---

## ⚙️ 参数调优

### chunk_size（块大小）

| 大小 | 优点 | 缺点 |
|------|------|------|
| 小（1000-2000） | 检索精准 | 上下文断裂 |
| 中（3000-5000） | 平衡 | 推荐 ⭐ |
| 大（8000+） | 上下文完整 | 检索粗糙 |

**推荐：** 4000 字符左右

### chunk_overlap（重叠）

- 重叠 10-20% 可以保持上下文连贯
- 推荐：`chunk_overlap = chunk_size * 0.1`

### 并行度

- 根据模型 API 限速调整
- 推荐：3-5 个并行

---

## ⚠️ 注意事项

### 1. 跨块关联弱

Map-Reduce 的致命弱点：每个块独立处理，无法看到全局。

**解决：**
- 先生成全书大纲
- 每块处理时传入大纲作为上下文

### 2. 摘要质量下降

多层汇总会导致信息丢失。

**解决：**
- 只用一层 Map-Reduce
- 汇总时用更强的模型

### 3. 成本控制

虽然可预测，但大文档成本仍高。

**解决：**
- 先用小模型做 Map
- 最后用大模型做 Reduce

---

## 🎯 适用场景

### ✅ 适合

- 大批量文档处理
- 不需要深度跨块关联
- 追求速度和成本可控
- 结构化文档（章节清晰）

### ❌ 不适合

- 需要深度推理的问题
- 跨章节复杂关联
- 精细分析任务

---

## 🔧 实战案例：处理 60 万字的书

### Step 1：分块策略

```
60万字 ≈ 20章
每章 3万字 → 按章节自然分块
```

### Step 2：Map 阶段（并行）

```python
# 每章生成摘要
summaries = parallel_process(chapters, lambda c: summarize(c))
```

每章输出：
- 核心概念（5-10个）
- 关键论点（3-5个）
- 金句摘录（5-10条）

### Step 3：Reduce 阶段

```python
# 汇总所有摘要
final = reduce(summaries)
```

输出：
- 全书框架
- 核心主题
- 重要概念清单

### Step 4：二次处理

如果需要更深入，可以对重要章节：
- 再次细分
- 更详细分析

---

## 📊 效果对比

| 方法 | 时间 | 质量 | 成本 |
|------|------|------|------|
| 直接塞 Claude | - | 溢出无法处理 | - |
| RAG | 需搭建系统 | ⭐⭐⭐⭐ | ⭐⭐ |
| Map-Reduce | ⏱️ 10-30分钟 | ⭐⭐⭐ | ⭐⭐ |
| 分层摘要 | ⏱️ 30-60分钟 | ⭐⭐⭐⭐ | ⭐⭐⭐ |

---

## 💡 最佳实践

1. **按章节分块** — 保持语义完整性
2. **并行度 3-5** — 控制 API 压力
3. **小模型 Map + 大模型 Reduce** — 成本优化
4. **保留中间结果** — 方便后续深挖

---

## 🛠️ 工具推荐

| 工具 | 说明 |
|------|------|
| **LangChain** | 内置 map_reduce 链 |
| **LlamaIndex** | 文档摘要功能 |
| **Google Workflows** | 云端并行编排 |
| **自定义脚本** | 灵活控制 |

---

*整理时间：2026-03-21 23:32*
