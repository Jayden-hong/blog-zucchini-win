# 操作日志

## 2026-01-28

### [05:22] 创建工作区
- 创建 `/home/ubuntu/projects/blog.zucchini.win/`
- 创建 README.md 和 SETUP.md

### [05:23] 安装 Hexo
- 全局安装 hexo-cli: `npm install hexo-cli -g`
- 初始化项目: `hexo init blog`
- 安装依赖: `npm install`
- Hexo 版本: 4.3.2
- Node 版本: 22.22.0

### [05:24] 配置主题
- 安装 Next 主题: `npm install hexo-theme-next`
- 修改 _config.yml:
  - title: Jayden's Blog
  - subtitle: 记录生活与技术
  - url: https://blog.zucchini.win
  - language: zh-CN
  - timezone: Asia/Shanghai
  - theme: next

### [05:25] 本地测试
- 生成静态文件: `hexo generate`
- 启动本地服务器: `hexo server --port 4000`
- 页面正常访问: http://localhost:4000/
- 生成了 49 个文件
- 测试完成，停止服务器

### [下一步]
- [ ] 创建第一篇文章
- [ ] 推送到 GitHub
- [ ] 配置 Cloudflare Pages
- [ ] 绑定域名
