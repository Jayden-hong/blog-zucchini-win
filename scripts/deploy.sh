#!/bin/bash
# Hexo 博客一键部署脚本
# 用途：生成静态文件 → 提交到 GitHub → 触发 Cloudflare Pages 自动部署

set -e  # 遇到错误立即退出

# 颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Hexo 博客自动部署开始...${NC}"

# 进入博客目录
cd "$(dirname "$0")/../blog"

# 1. 清理旧文件
echo -e "${YELLOW}📦 清理旧文件...${NC}"
hexo clean

# 2. 生成静态文件
echo -e "${YELLOW}🔨 生成静态文件...${NC}"
hexo generate

# 3. 检查是否有变更
if [ -z "$(git status --porcelain)" ]; then
    echo -e "${GREEN}✅ 没有新变更，无需部署${NC}"
    exit 0
fi

# 4. 提交到 Git
echo -e "${YELLOW}📝 提交变更到 Git...${NC}"
git add .
git commit -m "Auto deploy: $(date '+%Y-%m-%d %H:%M:%S')"

# 5. 推送到 GitHub
echo -e "${YELLOW}⬆️  推送到 GitHub...${NC}"
git push origin main

echo -e "${GREEN}✅ 部署完成！${NC}"
echo -e "${GREEN}Cloudflare Pages 将自动构建并发布到 blog.zucchini.win${NC}"
