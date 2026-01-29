# Blog.zucchini.win - Hexo 博客搭建项目

## 项目概述

- **域名**: blog.zucchini.win
- **技术栈**: Hexo (静态博客生成器) + GitHub (代码托管) + Cloudflare Pages (CDN + 托管)
- **状态**: 🚧 搭建中

## 技术架构

```
┌─────────────────────────────────────────────────────────────┐
│                    Cloudflare Pages                      │
│  (全球 CDN + SSL + 自动部署)                          │
└──────────────────────────┬──────────────────────────────┘
                           │ HTTPS
                           ▼
                    ┌──────────────┐
                    │  Hexo 构建  │
                    └──────┬───────┘
                           │ 拉取
                           ▼
                    ┌──────────────┐
                    │  GitHub 仓库 │
                    └──────────────┘
```

## 工作区结构

```
/home/ubuntu/projects/blog.zucchini.win/
├── README.md           # 项目概述（本文件）
├── SETUP.md           # 搭建步骤和过程记录
├── blog/              # Hexo 博客源码
└── logs/              # 操作日志
```

## 里程碑

- [ ] 初始化 Hexo 项目
- [ ] 配置主题
- [ ] 部署到 GitHub
- [ ] 配置 Cloudflare Pages
- [ ] 绑定域名 blog.zucchini.win
- [ ] 发布第一篇文章
- [ ] 配置评论系统（可选）
