# 刘海川个人网站 · 交互轨道与 3D 机械手版

个人作品集当前迭代版本：首页采用环形文字轨道与可拖拽的 3D 机械手，并归档了各项目的真实运行截图与实现说明。

## 当前分支内容

- `index.html` / `styles.css` / `app.js`：单页首页（环形轨道排版 + Three.js 机械手 + 项目卡片）
- 02 / ABOUT：两屏页式设计（P.01 个人档案 + 美利达挑战者300 车卡；P.02 身体记录 10 条游泳/骑行 ledger + 筛选 + 原始截图灯箱），样式与首页共用冰蓝 / CRT 视觉
- `assets/models/`：`mechanical-hand.glb`、`06.glb`、`mechanical-mesh.js`
- `assets/sports/`：运动记录原始截图（720w WebP + 230w 缩略图）与抠图描边的自行车 `bike-outlined.webp`
- `assets/projects/`：五个项目素材包（截图 PNG/WebP + `README.md` 实现流程）
  - `project-01-traffic/` 宁波交通执法系统
  - `project-02-live2d/` 小智 Live2D 数字人
  - `project-03-ai-cover/` AI 翻唱工作台
  - `project-03-xiaozhi-flash/` 小智固件 assets.bin 拆包结果与 21 个表情资源
  - `project-04-deeplearning/` 深度学习实验（含核心代码片段）
- `words/`：WordLab 单词实验室页面（学习模式流式 AI 笔记、训练模式四选一、词库管理）
- `worker.js`：Cloudflare Worker，提供 `/api/*`（词库 CRUD、AI 释义、SSE 流式学习笔记）
- `db/schema.sql` / `db/seed.sql`：D1 表结构与 123 条初始词库
- `docs/`：网站需求文档 v1.0（Markdown / Word）

## WordLab（单词实验室）

首页联系区卡片与页脚 `WORDLAB ↗` 进入 `/words/`。功能来自 `D:/DTCT/2026.4/4.24` 的 WordLab 项目，改为 Cloudflare Worker + D1 架构：

- 学习模式：`GET /api/learn/:word` 命中缓存直接返回；未命中时并行拉取 `/api/meaning/:word` 与 `POST /api/learn`（SSE 流式生成笔记），生成结束后写回 D1
- 训练模式：四选一，选项从词库其它词的释义中抽取
- 词库管理：导入（每行一个单词，最多 500）、搜索、编辑、删除、清空
- 写接口（`POST/PUT/DELETE /api/words*`）需 `Authorization: Bearer <ADMIN_TOKEN>`，前端口令存于 `sessionStorage`

配置项：

| 名称 | 类型 | 说明 |
| --- | --- | --- |
| `DB` | D1 binding | 库名 `personal-website-wordlab`（id 见 `wrangler.jsonc`） |
| `AI_BASE_URL` | var | 默认 `https://api.deepseek.com/anthropic` |
| `AI_MODEL` | var | 默认 `deepseek-v4-flash` |
| `AI_API_KEY` | secret | 上游 AI 密钥，仅通过 `wrangler secret put` 或 `.dev.vars` 提供 |
| `ADMIN_TOKEN` | secret | 词库写接口口令 |

本地开发：`.dev.vars` 写入 `ADMIN_TOKEN` 与 `AI_API_KEY`，然后

```bash
npx wrangler dev --local --port 8787
npx wrangler d1 execute personal-website-wordlab --local --file=db/schema.sql
npx wrangler d1 execute personal-website-wordlab --local --file=db/seed.sql
```

首次部署到新环境时依次执行（远程 D1 不支持 `BEGIN TRANSACTION`，`seed.sql` 已去掉事务包裹）：

```bash
npx wrangler d1 create personal-website-wordlab   # 将返回的 id 写入 wrangler.jsonc
npx wrangler d1 execute personal-website-wordlab --remote --file=db/schema.sql
npx wrangler d1 execute personal-website-wordlab --remote --file=db/seed.sql
npx wrangler secret put ADMIN_TOKEN
npx wrangler secret put AI_API_KEY
```

## 本地预览

直接双击 `index.html`，或用任意静态服务器打开：

```bash
python -m http.server 8080
```


## 部署到 Cloudflare

当前分支为 Worker + 静态资源（`wrangler.jsonc`，名称 `personal-website`，`run_worker_first: ["/api/*"]`，`.assetsignore` 排除 Worker 源码、`db/`、草稿、文档与本地配置）：

```bash
npx wrangler deploy --message "<本次更新说明>"
```

线上地址：https://personal-website.ch1l.workers.dev/

## 其它分支

- `main`：六页站版本（`/about/`、`/projects/`、`/sports/`、`/ai-covers/`、`/contact/`、`/words/`），包含 Worker + D1 WordLab 代码。

## 待补资料

- 真实公开邮箱与微信
- 项目 05 / 06 的 3DM 源文件与说明
- AI 翻唱可公开播放的音频样例与授权
- Live2D 第三方素材及 DTCT 表情形象的公开授权确认
