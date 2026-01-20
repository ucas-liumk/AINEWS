# n8n 全网资讯热点捕捉器（本地部署）

## 目录
- `E:/AINEWS/workflows/n8n_info_aggregator.json`：工作流文件（已获取）
- `E:/AINEWS/n8n_hotspot_doc.md`：教程文档（从飞书文档提取）
- `E:/AINEWS/docker-compose.yml`：本地部署 n8n（可选）
- `E:/AINEWS/n8n_import_checklist.md`：导入与配置检查清单

## 本地部署（npx）
```bash
$env:N8N_USER_FOLDER="E:/AINEWS/n8n_data"; $env:N8N_PORT="5678"; npx --yes n8n
```

## 本地部署（Docker）
方式一：Docker Compose
```bash
cd "E:/AINEWS"
docker compose up -d
```

方式二：Docker Run（与教程一致）
```bash
docker volume create n8n_data
docker run -d --name n8n --restart unless-stopped -p 5678:5678 -v n8n_data:/home/node/.n8n docker.n8n.io/n8nio/n8n
```

启动后访问：`http://localhost:5678`

## 导入工作流
n8n → Workflows → Import from File → 选择文件：
`"E:/AINEWS/workflows/n8n_info_aggregator.json"`

## 必填凭据（n8n Credentials）
- `deepSeekApi`：DeepSeek API Key
- `feishuCredentialsApi`：飞书应用 AppID / AppSecret
- `redditOAuth2Api`：Reddit OAuth2
- `httpHeaderAuth`：X/Twitter API Key（Header: `X-API-Key`）
- `httpQueryAuth`：YouTube API Key（Query 参数 `key=...`）或其他第三方 API（参考文档）

## 需要手动检查的节点
- Feishu/多维表格相关节点：补全 App Token、Table ID、字段映射
- X/Twitter/YouTube/Reddit 节点：补全 API 参数与检索条件
- 定时器：按需要调整频率

## 参考
- `E:/AINEWS/n8n_hotspot_doc.md`
