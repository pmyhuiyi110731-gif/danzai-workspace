# OpenClaw 崩溃问题诊断报告

## 发现的问题

### 1. **双 Gateway 进程冲突**（严重）
```
peng       90917  openclaw-gateway  (00:46启动)
root      114344  openclaw-gateway  (01:24启动)
```
**问题**：两个 Gateway 同时运行会导致消息重复处理、状态冲突

### 2. **版本不匹配**（配置问题）
```
Config was last written by a newer OpenClaw (2026.3.13); current version is 2026.3.8.
```
**问题**：配置文件用新版写入，但运行旧版，可能导致兼容性问题

### 3. **SESSION-STATE.md 编辑失败**（文件处理问题）
```
[tools] edit failed: Could not find the exact text in SESSION-STATE.md
```
**问题**：文本匹配失败，可能原因：
- 文件在编辑时被其他进程修改
- 换行符/空格不匹配
- 两个 Gateway 同时操作同一文件

### 4. **飞书卡片创建失败**（回复报错）
```
feishu: streaming start failed: Error: Create card request failed with HTTP 400
```
**问题**：飞书消息卡片创建失败，导致回复异常

### 5. **运行超时**（长时间任务）
```
embedded run timeout: timeoutMs=120000
```
**问题**：某些任务超过120秒超时

---

## 解决方案

### 立即执行

1. **停止所有 Gateway，只保留一个**
   ```bash
   openclaw gateway stop
   # 检查是否还有残留进程
   ps aux | grep openclaw-gateway
   # 如有残留，手动 kill
   kill -9 <PID>
   # 重新启动
   openclaw gateway start
   ```

2. **更新 OpenClaw 到最新版**
   ```bash
   pnpm update -g openclaw
   # 或
   openclaw upgrade
   ```

3. **修复 SESSION-STATE.md 编辑问题**
   - 添加重试机制：编辑失败时重新读取文件再尝试
   - 使用文件锁防止并发修改
   - 或者改用 `write` 工具替代 `edit`（覆盖写而非替换）

### 配置优化

4. **调整超时时间**（如需处理大文件）
   ```bash
   openclaw config set agent.timeoutMs 300000  # 5分钟
   ```

5. **禁用飞书卡片（如不需要）**
   ```bash
   openclaw config set channels.feishu.capabilities.inlineButtons none
   ```

6. **清理重复插件**
   ```bash
   openclaw config set plugins.allow '["feishu","adp-openclaw","wecom"]'  # 只保留需要的
   ```

---

## 建议的排查步骤

1. 先执行 **解决方案1+2**（停止双进程 + 更新版本）
2. 观察是否还有报错
3. 如仍有文件处理问题，改用 `write` 工具代替 `edit`
4. 监控日志：`tail -f /tmp/openclaw-0/openclaw-*.log`

---

生成时间：2026-03-22
