# 博客部署指南

## 🚀 一键部署流程

### 前置准备（只需做一次）

#### 1. 创建 GitHub 仓库
```bash
# 在 GitHub 创建新仓库（推荐名称：blog-zucchini-win）
# 设置为 Private 或 Public
```

#### 2. 配置 Git Remote
```bash
cd /home/ubuntu/projects/blog.zucchini.win
git remote add origin https://github.com/你的用户名/blog-zucchini-win.git
git branch -M main
git push -u origin main
```

#### 3. 配置 Cloudflare Pages
1. 登录 Cloudflare Dashboard
2. 进入 Pages → 创建项目
3. 连接 GitHub 仓库：`blog-zucchini-win`
4. 构建设置：
   - **构建命令**: `cd blog && npm install && hexo generate`
   - **构建输出目录**: `blog/public`
   - **根目录**: `/`
   - **Node.js 版本**: `18` 或 `20`
5. 保存并部署

#### 4. 绑定自定义域名
1. 在 Cloudflare Pages 项目设置中
2. 自定义域 → 添加自定义域
3. 输入：`blog.zucchini.win`
4. 按照提示添加 DNS 记录（CNAME）

---

## ✍️ 日常使用

### 写新文章
```bash
cd /home/ubuntu/projects/blog.zucchini.win
./scripts/new-post.sh "文章标题"

# 编辑文章
vim blog/source/_posts/文章标题.md
```

### 一键部署
```bash
cd /home/ubuntu/projects/blog.zucchini.win
./scripts/deploy.sh
```

**部署过程**：
1. 清理旧文件
2. 生成静态文件
3. 提交到 Git
4. 推送到 GitHub
5. Cloudflare Pages 自动构建并发布

**预计时间**：1-3 分钟

---

## 📝 文章格式

每篇文章的 Front Matter：
```markdown
---
title: 文章标题
date: 2026-01-28 18:30:00
tags:
  - AI
  - 技术
categories:
  - 技术分享
---

# 这里是正文...
```

---

## 🛠️ 常用命令

### 本地预览
```bash
cd blog
hexo server --port 4000
# 访问 http://localhost:4000
```

### 清理缓存
```bash
cd blog
hexo clean
```

### 生成静态文件
```bash
cd blog
hexo generate
```

---

## 🔧 故障排查

### 部署失败
1. 检查 GitHub 仓库是否可访问
2. 检查 Cloudflare Pages 构建日志
3. 确认构建命令和输出目录配置正确

### 样式丢失
1. 确认 `_config.yml` 中的 `url` 设置正确
2. 重新生成：`hexo clean && hexo generate`

### 文章不显示
1. 检查文章 Front Matter 格式
2. 确认文件名和日期
3. 查看构建日志

---

## 📊 自动化程度

- ✅ 一键创建文章
- ✅ 一键部署
- ✅ 自动构建
- ✅ 自动发布
- ⏳ TODO: CI/CD 自动测试

**省时效果**：从 10 分钟手动部署 → 1 分钟一键完成
