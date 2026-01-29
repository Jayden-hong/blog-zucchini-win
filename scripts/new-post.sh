#!/bin/bash
# 一键创建新文章并自动部署

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 检查参数
if [ -z "$1" ]; then
    echo -e "${RED}❌ 用法: ./new-post.sh \"文章标题\"${NC}"
    exit 1
fi

TITLE="$1"

echo -e "${GREEN}📝 创建新文章: $TITLE${NC}"

cd "$(dirname "$0")/../blog"

# 创建文章
hexo new post "$TITLE"

echo -e "${YELLOW}文章已创建，路径: source/_posts/$(echo $TITLE | sed 's/ /-/g').md${NC}"
echo -e "${YELLOW}编辑完成后运行: ./scripts/deploy.sh 进行部署${NC}"
