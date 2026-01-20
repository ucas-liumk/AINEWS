# n8n 导入与配置检查清单（本地部署）

## 0. 本地 n8n 启动
- [ ] 运行 n8n：

```powershell
$env:N8N_USER_FOLDER="E:/AINEWS/n8n_data"; $env:N8N_PORT="5678"; npx --yes n8n
```

- [ ] 访问 `http://localhost:5678` 可打开 n8n UI

## 1. 工作流导入
- [ ] 在 n8n UI 中确认已存在工作流：`n8n信息聚合器`
- [ ] 如未出现：`Workflows -> Import from File` 导入
  - 文件：`"E:/AINEWS/workflows/n8n_info_aggregator.json"`

## 2. 必要凭据（Credentials）
> 需在 `Credentials` 中新建或绑定同名凭据，然后回到工作流节点绑定。

- [ ] `DeepSeek account`（类型：DeepSeek API）
  - [ ] API Key
- [ ] `Feishu Credentials account`（类型：Feishu App）
  - [ ] App ID
  - [ ] App Secret
- [ ] `Reddit account`（类型：Reddit OAuth2）
  - [ ] Client ID
  - [ ] Client Secret
  - [ ] Scopes（按文档）
- [ ] `Header Auth account`（类型：HTTP Header Auth）
  - [ ] Header Name: `X-API-Key`
  - [ ] Header Value: X/Twitter API Key
- [ ] `Header Auth account 2`（类型：HTTP Header Auth）
  - [ ] Header Name: `X-RapidAPI-Key`
  - [ ] Header Value: RapidAPI Key
- [ ] `Query Auth account`（类型：HTTP Query Auth）
  - [ ] Query Param Name: `key`
  - [ ] Query Param Value: YouTube Data API Key

## 3. 需补齐的节点参数
- [ ] Feishu Bitable 节点（4 个 `Feishu Node`）
  - [ ] App Token
  - [ ] Table ID
- [ ] 飞书群机器人 Webhook（3 个 HTTP Request 节点）
  - [ ] `HTTP Request1` URL
  - [ ] `HTTP Request7` URL
  - [ ] `HTTP Request8` URL
- [ ] 关键词与筛选条件（按需调整）
  - [ ] `Get Tweets` / `Get Tweets2` / `1天内视频热点` / `HTTP Request2`

## 4. 运行与验证
- [ ] 在 n8n UI 中手动执行工作流一次
- [ ] 验证输出
  - [ ] 飞书群收到卡片消息
  - [ ] Bitable 表新增记录
  - [ ] n8n Execution 记录为 Success

## 5. 常见问题排查
- [ ] 缺少凭据：检查节点右侧红色提示并补齐
- [ ] API 限流/401：核对 Key 与权限范围
- [ ] Bitable 写入失败：确认 App Token / Table ID 与字段映射
