FROM n8nio/n8n:latest

USER root

# 安装飞书社区节点
RUN npm install -g n8n-nodes-feishu-lite@0.4.3

# 清理缓存
RUN npm cache clean --force

USER node
WORKDIR /home/node
