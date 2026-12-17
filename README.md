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
- `docs/`：网站需求文档 v1.0（Markdown / Word）

## 本地预览

直接双击 `index.html`，或用任意静态服务器打开：

```bash
python -m http.server 8080
```


## 部署到 Cloudflare

当前分支为静态资源 Worker（`wrangler.jsonc`，名称 `personal-website`，`.assetsignore` 排除草稿、文档与本地配置）：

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
