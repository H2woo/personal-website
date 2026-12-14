# 刘海川个人网站

刘海川的个人作品集、AI 实践记录与 WordLab 单词实验室。

## 页面

- `/` 首页
- `/about/` 个人简介
- `/projects/` 六个精选项目
- `/sports/` 游泳与骑行
- `/ai-covers/` MSST、Seed-VC 与 Adobe Audition 翻唱流程
- `/contact/` 公开联系方式
- `/words/` WordLab 辅助工具

## 本地运行

```powershell
npx wrangler dev --local --port 8787 --var ADMIN_TOKEN:local-test
```

访问 `http://127.0.0.1:8787/`。项目使用 Worker API 与本地 D1，不能直接双击 `index.html` 访问完整功能。

## 文档

- [网站需求文档 v1.0](docs/WEBSITE_REQUIREMENTS_v1.0.md)
- [网站需求文档 Word 版](docs/刘海川个人网站需求文档_v1.0.docx)
- 设计稿位于 `docs/design/`

## 状态

- 本地 D1 已导入 123 个 WordLab 词条。
- 项目 05、06 等待 3DM 模型资料。
- 联系邮箱与微信仍为占位信息。
- 公开部署前需完成远程 D1、管理员 Secret 与 Cloudflare Worker 更新。
