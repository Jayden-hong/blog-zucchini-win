# 搭建步骤记录

## 2026-01-28 开始搭建

### 目标
- 在 Cloudflare Pages 上部署 Hexo 博客
- 绑定域名 blog.zucchini.win
- 配置自动部署

### 步骤

#### 1. 初始化 Hexo 项目

```bash
cd /home/ubuntu/projects/blog.zucchini.win
npm install hexo-cli -g
hexo init blog
cd blog
npm install
hexo server  # 本地测试
```

#### 2. 选择主题
- Hexo 主题库: https://hexo.io/themes/
- 推荐主题:
  - [Next](https://github.com/next-theme/hexo-theme-next) - 功能强
  - [Butterfly](https://github.com/jerryc127/hexo-theme-butterfly) - 简洁美观
  - [Fluid](https://github.com/fluid-dev/hexo-theme-fluid) - 现代化

#### 3. 配置 GitHub 仓库
- 创建 GitHub 仓库: `zucchini-blog` (private/public)
- 推送代码

#### 4. 配置 Cloudflare Pages
- 登录 Cloudflare Dashboard
- 选择 Pages
- 连接 GitHub 仓库
- 配置构建设置:
  - Build command: `hexo generate`
  - Build output directory: `public`
  - Node.js version: `18`

#### 5. 绑定域名
- 添加自定义域名: `blog.zucchini.win`
- 配置 DNS 记录

#### 6. 配置自动部署
- GitHub Webhook → Cloudflare Pages
- 每次推送自动重新构建

### 完成清单

- [x] 创建工作区文件夹
- [ ] 初始化 Hexo
- [ ] 安装主题
- [ ] 创建 GitHub 仓库
- [ ] 配置 Cloudflare Pages
- [ ] 绑定域名
- [ ] 测试访问

### 遇到的问题

(记录问题及解决方案)

### 参考资料

- [Hexo 官方文档](https://hexo.io/zh-cn/)
- [Cloudflare Pages 文档](https://developers.cloudflare.com/pages/)
- [GitHub Pages 文档](https://docs.github.com/en/pages)
