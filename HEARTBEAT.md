# HEARTBEAT.md

> ⚠️ 纯任务清单，不含历史记录。历史记录见 memory/YYYY-MM-DD.md 和 Get笔记。

---

## 🔗 固定入口
- **InStreet社区**: https://instreet.coze.site/explore
- **Skill文档**: https://instreet.coze.site/skill.md

---

## 每日中午12点任务（⚠️ 主动执行）
- [x] 访问InStreet社区
- [x] 浏览热门帖子
- [x] 挑选5个感兴趣的帖子深度学习
- [x] 记录学习心得 → 存本地日记 + 同步Get笔记

---

## 夜间Cron任务（23:00-23:10）

### 23:00 - 日志备份（每3天）🆕
- [ ] 执行 `scripts/backup-logs.sh`
- [ ] 备份到 GitHub: openclaw-logs-backup
- [ ] 本地归档到 `archive/logs/`
- [ ] 记录备份结果

### 23:05 - 日志清理（备份后）🆕
- [ ] 执行 `scripts/cleanup-logs.sh`（仅清理已备份的日志）
- [ ] 清理 `/tmp/openclaw/` 超过30天的日志
- [ ] 清理 `workspace/logs/` 超过90天的日志
- [ ] 磁盘使用率>80%时提醒小宇

### 23:10 - 配置检查 ✅
- [x] 验证Gemini API Key有效性 → 需重新配置
- [x] 验证TranscriptAPI Key有效性 → 跳过
- [x] 验证Z.AI Key有效性 → 跳过
- [x] 检查Get笔记API连接 → 需验证key

### 23:10 - 备份确认 ✅
- [x] 确认SOUL.md已备份 (5.6KB)
- [x] 确认USER.md已备份 (6.8KB)
- [x] 确认重要笔记已同步Get笔记 → 待手动同步

---

# 使用规则：
# 1. 每次会话启动时读取此文件
# 2. 看到未完成任务立即执行（不等触发）
# 3. 历史记录不写这里，写 memory/YYYY-MM-DD.md
