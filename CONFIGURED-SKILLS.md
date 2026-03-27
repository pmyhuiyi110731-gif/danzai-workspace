# 蛋仔已配置Skill清单（集中记录）

> 创建日期：2026-03-26
> 更新规则：每次配置变更后立即更新
> 位置：`/root/.openclaw/workspace/CONFIGURED-SKILLS.md`

---

## 📊 配置总览

| 统计项 | 数量 |
|:---|:---:|
| 已配置API Key | 7个 |
| 零配置可用 | 25个 |
| **立即可用总计** | **32个** |
| 未配置 | 9个 |
| **Skill总计** | **47个** |

---

## 🔑 已配置API Key（7个）

### 1. Get笔记
| 项目 | 内容 |
|:---|:---|
| **用途** | 个人笔记和知识库管理 |
| **API Key** | `gk_live_8b6004b2bd03173c.dfd299043a6ab29675b94ee16fba9159cfaf0f46dd18eeda` |
| **Client ID** | `cli_a1b2c3d4e5f6789012345678abcdef90` |
| **配置位置** | `~/.openclaw/openclaw.json` |
| **状态** | ✅ 可用 |

**功能**：
- 一键保存链接/图片/文本为笔记
- 查询和获取笔记
- 知识库和标签管理
- 语义搜索

---

### 2. Gemini Deep Research
| 项目 | 内容 |
|:---|:---|
| **用途** | 复杂调研、竞争分析、市场研究 |
| **API Key** | `AIzaSyAj4rbwXHBQ7xDSzEuwyIinKakiRtHM-pI` |
| **环境变量** | `GEMINI_API_KEY` |
| **配置位置** | `~/.openclaw/openclaw.json` |
| **状态** | ✅ 可用 |

**关联Skill**：
- `gemini-deep-research`
- `gemini-image`（共用同一Key）
- `gemini-yt-video-transcript`（共用同一Key）

---

### 3. Z.AI Search
| 项目 | 内容 |
|:---|:---|
| **用途** | AI优化网络搜索 |
| **API Key** | `50a9443ad3114a0382cc4beadf8da6b1.ovv5DmTSsHxHB1yN` |
| **环境变量** | `ZAI_API_KEY` |
| **配置位置** | `~/.openclaw/openclaw.json` |
| **状态** | ✅ 可用 |

---

### 4. TranscriptAPI
| 项目 | 内容 |
|:---|:---|
| **用途** | YouTube转录、视频搜索、频道监控 |
| **API Key** | `sk_8KWDc5z8zFwiXV5CzYt9HH19JbKXmTGMjRwVzigcGQ4` |
| **环境变量** | `TRANSCRIPT_API_KEY` |
| **配置位置** | `~/.openclaw/openclaw.json` |
| **免费额度** | 100 credits |
| **状态** | ✅ 可用 |

---

### 5. Tavily Search
| 项目 | 内容 |
|:---|:---|
| **用途** | 网络搜索（Brave替代方案） |
| **API Key** | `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` |
| **环境变量** | `TAVILY_API_KEY` |
| **配置位置** | `~/.openclaw/.env` |
| **状态** | ✅ 可用 |

---

### 6. GitHub CLI
| 项目 | 内容 |
|:---|:---|
| **用途** | PR、Issue、CI管理 |
| **账号** | `pmyhuiyi110731-gif` |
| **协议** | HTTPS |
| **Token** | `ghp_************************************` |
| **权限** | gist, read:org, repo |
| **配置位置** | `~/.config/gh/hosts.yml` |
| **状态** | ✅ 可用 |

---

### 7. 飞书生态
| 项目 | 内容 |
|:---|:---|
| **用途** | 飞书文档/云空间/权限/Wiki管理 |
| **相关Skill** | feishu-doc, feishu-drive, feishu-perm, feishu-wiki |
| **配置位置** | `~/.openclaw/credentials/feishu-default-allowFrom.json` |
| **允许用户** | `ou_fcbf4c8ceaac5a3bdf7edda14e6491ab` |
| **状态** | ✅ 可用（当前在用） |

---

## 🟢 零配置可用（25个）

这些Skill无需API Key或额外配置，开箱即用：

### 日常工具（3个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **weather** | 天气查询 | 使用wttr.in和Open-Meteo，无需API |
| **agent-browser** | 浏览器自动化 | 已安装agent-browser CLI |
| **office-automation** | Word/Excel处理 | Python依赖已安装 |

### 知识管理（4个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **ontology** | 知识图谱 | 本地存储 |
| **memory-setup-openclaw** | 记忆系统配置 | 本地文件 |
| **self-improving-agent** | 自我改进 | 本地记录错误 |
| **proactive-agent** | 主动Agent | 静默准备 |

### AI增强（2个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **ai-humanizer** | AI文本人性化 | 本地处理 |
| **clawsec-suite** | 安全套件 | 安全审计 |

### 角色（2个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **ceo** | CEO角色 | 战略决策 |
| **find-skills** | 发现技能 | 查找安装 |

### 安全（1个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **skill-vetter** | Skill安全检查 | 安装前检查 |

### 多引擎搜索（5个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **multi-search-engine** | 17引擎搜索聚合 | 无需API，可能遇验证码 |
| **multi-search-engine-2-0-1** | 搜索引擎2.0 | 同上 |
| **academic-search** | 学术搜索 | 无需API |
| **zai-search** | Z.AI搜索 | 已配置API Key |
| **tavily-search** | Tavily搜索 | 已配置API Key |

### 内容聚合（4个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **hot-news-aggregator** | 热点新闻 | 社会/科技/军事 |
| **news-aggregator** | 新闻聚合 | 国内外新闻 |
| **rss-aggregator** | RSS聚合 | RSS订阅管理 |
| **miliger-playwright-scraper** | Playwright爬虫 | 需Playwright |

### 飞书生态（4个）
| Skill | 用途 | 备注 |
|:---|:---|:---|
| **feishu-doc** | 飞书文档 | 已配置 |
| **feishu-drive** | 飞书云空间 | 已配置 |
| **feishu-perm** | 飞书权限 | 已配置 |
| **feishu-wiki** | 飞书知识库 | 已配置 |

---

## ❌ 未配置（9个）

这些Skill需要额外配置才能使用：

| Skill | 需配置内容 | 优先级 |
|:---|:---|:---:|
| tencentcloud-lighthouse-skill | 腾讯云SecretId/SecretKey | 低 |
| tencent-cos-skill | 腾讯云COS配置 | 低 |
| tencent-docs | 腾讯文档授权 | 低 |
| xiaohongshu-deep-research | xiaohongshu-mcp服务 | 低 |
| youtube-transcript | WireGuard VPN | 中 |
| youtube-watcher | 代理/VPN | 中 |
| local-whisper | 下载模型(39M-1.5G) | 低 |
| smart-cron | Cron任务配置 | 低 |
| paddleocr-text-recognition | API配置 | 中 |

---

## 📁 配置文件位置汇总

| 文件 | 用途 |
|:---|:---|
| `~/.openclaw/openclaw.json` | 主要配置（API Keys） |
| `~/.openclaw/.env` | 环境变量（TAVILY_API_KEY） |
| `~/.openclaw/credentials/` | 凭据存储（飞书） |
| `~/.config/gh/hosts.yml` | GitHub CLI配置 |

---

## 📝 更新日志

| 日期 | 更新内容 |
|:---|:---|
| 2026-03-26 | 创建文档，盘点47个Skill，32个可用，9个未配置 |

---

*本文档为Skill配置的单一事实来源，变更时立即更新。*
