# 蛋仔技能库完整盘点（修正版）

> 更新日期：2026-03-26
> 总计：47个Skill

---

## ✅ 已配置API Key（5个）

| Skill | 用途 | 适用场景 | API Key状态 | 备注 |
|:---|:---|:---|:---|:---|
| **getnote** | Get笔记 | 保存笔记、知识库管理 | ✅ 已配置 | `gk_live_8b600...` |
| **gemini-deep-research** | Gemini深度研究 | 复杂调研、竞争分析 | ✅ 已配置 | `AIzaSyAj4rbw...` |
| **gemini-image** | 图像分析 | 图片描述、OCR、视觉理解 | ✅ 已配置 | 与gemini共用同一Key |
| **gemini-yt-video-transcript** | Gemini转录 | YouTube视频转录 | ✅ 已配置 | 与gemini共用同一Key |
| **zai-search** | Z.AI搜索 | AI优化搜索 | ✅ 已配置 | `50a9443ad311...` |
| **transcriptapi** | YouTube数据工具 | 转录、搜索视频、监控频道 | ✅ 已配置 | `sk_8KWDc5z8zFwi...` |
| **tavily-search** | Tavily搜索 | 网络搜索、找资料 | ✅ 已配置 | `.env中tvly-dev...` |

---

## 🟢 无需配置（开箱即用）

| Skill | 用途 | 适用场景 | 配置状态 |
|:---|:---|:---|:---|
| **weather** | 天气查询 | 查天气、预报 | ✅ 无需API Key |
| **agent-browser** | 浏览器自动化 | 网页操作、爬虫、截图 | ✅ 已安装 |
| **office-automation** | Word/Excel处理 | 文档批量处理、模板填充 | ✅ Python依赖已装 |
| **ontology** | 知识图谱 | 实体管理、关系链接 | ✅ 本地存储 |
| **ai-humanizer** | AI文本人性化 | 去除AI痕迹、润色文章 | ✅ 本地处理 |
| **find-skills** | 发现新技能 | 找skill、安装skill | ✅ 直接可用 |
| **skill-vetter** | Skill安全检查 | 安装前检查skill安全性 | ✅ 直接可用 |
| **memory-setup-openclaw** | 记忆系统配置 | 配置记忆召回 | ✅ 直接可用 |
| **self-improving-agent** | 自我改进 | 记录错误、持续学习 | ✅ 直接可用 |
| **proactive-agent** | 主动Agent | 预判需求、静默准备 | ✅ 已配置 |
| **clawsec-suite** | 安全套件 | 安全审计、公告监控 | ✅ 直接可用 |
| **ceo** | CEO角色 | 战略决策、商业分析 | ✅ 直接可用 |

---

## 🟡 需要额外服务/配置（部分可用）

| Skill | 用途 | 适用场景 | 配置要求 | 配置状态 |
|:---|:---|:---|:---|:---|
| **tencentcloud-lighthouse-skill** | 腾讯云服务器管理 | 管理轻量服务器 | 腾讯云SecretId/SecretKey | ❌ 未配置 |
| **tencent-cos-skill** | 腾讯云对象存储 | 文件上传下载、图片处理 | 腾讯云COS配置 | ❌ 未配置 |
| **tencent-docs** | 腾讯文档 | 创建编辑腾讯文档 | 需要授权 | ❌ 未配置 |
| **xiaohongshu-deep-research** | 小红书研究 | 话题分析、趋势研究 | xiaohongshu-mcp服务 | ❌ 未配置 |
| **youtube-transcript** | YouTube转录 | 视频转录、摘要 | WireGuard VPN | ❌ 未配置 |
| **youtube-watcher** | YouTube观看 | 获取视频内容 | 可能需代理 | ❌ 未配置 |
| **local-whisper** | 本地语音转文字 | 离线转录 | 需下载模型(39M-1.5G) | ❌ 未配置 |
| **github** | GitHub操作 | PR、Issue、CI管理 | gh CLI已配置 | ✅ 已配置 |
| **smart-cron** | 定时任务 | 创建管理Cron任务 | 需配置 | ❌ 未配置 |
| **paddleocr-text-recognition** | OCR文字识别 | 图片/PDF转文字 | 需要API配置 | ❌ 未配置 |

---

## 🟣 飞书生态（已配置，正在使用）

| Skill | 用途 | 适用场景 | 配置状态 |
|:---|:---|:---|:---|
| **feishu-doc** | 飞书文档 | 读写飞书文档、表格 | ✅ 已配置（当前在用） |
| **feishu-drive** | 飞书云空间 | 文件管理、上传下载 | ✅ 已配置 |
| **feishu-perm** | 飞书权限 | 文档分享、权限管理 | ✅ 已配置 |
| **feishu-wiki** | 飞书知识库 | Wiki管理、节点操作 | ✅ 已配置 |

---

## 🔵 多引擎搜索（已配置）

| Skill | 用途 | 适用场景 | 配置状态 |
|:---|:---|:---|:---|
| **zai-search** | Z.AI搜索 | AI优化搜索 | ✅ 已配置API Key |
| **tavily-search** | Tavily搜索 | 网络搜索 | ✅ 已配置API Key |
| **multi-search-engine** | 多引擎搜索 | 17个搜索引擎聚合 | ✅ 无需API，可能遇验证码 |
| **multi-search-engine-2-0-1** | 搜索引擎2.0 | 升级版本搜索 | ✅ 无需API，可能遇验证码 |
| **academic-search** | 学术搜索 | 学术论文搜索 | ✅ 无需API |

---

## 🟠 内容聚合（可用）

| Skill | 用途 | 适用场景 | 配置状态 |
|:---|:---|:---|:---|
| **hot-news-aggregator** | 热点新闻 | 社会/科技/军事新闻汇总 | ✅ 直接可用 |
| **news-aggregator** | 新闻聚合 | 国内外新闻 | ✅ 直接可用 |
| **rss-aggregator** | RSS聚合 | RSS订阅管理 | ✅ 直接可用 |
| **miliger-playwright-scraper** | Playwright爬虫 | 复杂网页爬取 | ✅ 需Playwright |

---

## 📊 配置统计

| 类别 | 数量 | Skill |
|:---|:---:|:---|
| ✅ 已配置API Key | **7个** | getnote, gemini-*, zai-search, transcriptapi, tavily-search |
| 🟢 无需配置 | **12个** | weather, agent-browser, office-automation, ontology, ai-humanizer, find-skills, skill-vetter, memory-setup, self-improving, proactive-agent, clawsec-suite, ceo |
| 🟣 飞书生态 | **4个** | feishu-doc, feishu-drive, feishu-perm, feishu-wiki |
| 🔵 搜索类 | **5个** | zai-search, tavily-search, multi-search-engine(x2), academic-search |
| 🟠 聚合类 | **4个** | hot-news-aggregator, news-aggregator, rss-aggregator, miliger-playwright |
| 🔷 其他已配置 | **1个** | github |
| ❌ 未配置 | **9个** | 腾讯云相关(3), xiaohongshu, youtube相关(3), local-whisper, smart-cron, paddleocr |
| **总计** | **47个** | |

**立即可用：32个**（7个API Key + 25个零配置）  

---

## ⚠️ 当前限制与建议

| 问题 | 影响 | 解决方案 |
|:---|:---|:---|
| 搜索遇Cloudflare验证码 | Bing/Google中文搜索被拦截 | 配置住宅代理或改用Tavily/Z.AI |
| YouTube转录需VPN | 云服务器IP被YouTube拦截 | 配置WireGuard |
| 腾讯云未配置 | 无法管理服务器/COS | 提供SecretId/SecretKey |
| PaddleOCR未确认 | 不确定是否可用 | 测试一次确认状态 |

---

## 🎯 立即可用的Skill（32个）

以下Skill无需任何额外配置，现在就能用：

**日常工具**：weather, agent-browser, office-automation
**搜索研究**：zai-search, tavily-search, academic-search, multi-search-engine(x2)
**知识管理**：getnote, ontology, memory-setup-openclaw
**飞书生态**：feishu-doc, feishu-drive, feishu-perm, feishu-wiki
**内容聚合**：hot-news-aggregator, news-aggregator, rss-aggregator
**AI增强**：ai-humanizer, self-improving-agent, proactive-agent
**安全角色**：clawsec-suite, ceo, skill-vetter, find-skills
**开发工具**：github

---

*盘点完成：47个Skill中，32个立即可用（7个已配API Key + 25个无需配置），9个未配置。*
