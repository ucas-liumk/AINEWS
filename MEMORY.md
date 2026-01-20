# n8n Docker 部署 - 进度记忆

> 最后更新: 2026-01-20

## 当前状态

| 任务 | 状态 | 说明 |
|------|------|------|
| Dockerfile 创建 | ✅ 完成 | 预装 n8n-nodes-feishu-lite@0.4.3 |
| docker-compose.yml | ✅ 完成 | 包含时区、社区节点、健康检查配置 |
| 旧节点缓存清理 | ✅ 完成 | 删除了 n8n_data/.n8n/nodes 目录 |
| Docker Desktop 安装 | ⏳ 等待中 | 需要用户手动安装 |
| 构建镜像 | ⬜ 待执行 | `docker-compose build --no-cache` |
| 启动容器 | ⬜ 待执行 | `docker-compose up -d` |
| 验证部署 | ⬜ 待执行 | 访问 http://localhost:5678 |

## 阻塞原因

**Docker Desktop 未安装**

用户需要：
1. 访问 https://docker.com/products/docker-desktop 下载安装
2. 安装后重启电脑
3. 启动 Docker Desktop，等待鲸鱼图标变绿
4. 回复 "Docker 好了" 继续部署

## 文件清单

```
E:\AINEWS\
├── Dockerfile              # 自定义镜像，预装飞书节点
├── docker-compose.yml      # Docker Compose 配置
├── MEMORY.md               # 本文件
├── README.md               # 项目说明
├── n8n_data/               # n8n 数据目录
│   └── .n8n/
│       ├── config
│       └── database.sqlite
└── workflows/
    └── n8n_info_aggregator.json  # 待导入的工作流
```

## 配置详情

### Dockerfile
```dockerfile
FROM n8nio/n8n:latest
USER root
RUN npm install -g n8n-nodes-feishu-lite@0.4.3
RUN npm cache clean --force
USER node
WORKDIR /home/node
```

### docker-compose.yml 关键配置
- 端口: 5678
- 时区: Asia/Shanghai
- 社区节点: 已启用
- 数据持久化: n8n_data 命名卷
- 健康检查: 30秒间隔

## 后续步骤

Docker 安装完成后执行：

```powershell
cd E:\AINEWS
docker-compose build --no-cache
docker-compose up -d
docker-compose logs -f
```

验证：
1. 访问 http://localhost:5678
2. 创建管理员账户
3. 搜索 "Feishu" 节点确认可用
4. 导入 workflows/n8n_info_aggregator.json
5. 配置凭证（DeepSeek, Feishu, Reddit, Twitter, YouTube）

## 故障排除

### "Class could not be found" 错误
```powershell
docker exec -it n8n sh -c "rm -rf /home/node/.n8n/nodes/*"
docker-compose restart
```

### 权限错误
```powershell
docker exec -it -u root n8n sh -c "chown -R node:node /home/node/.n8n"
```
