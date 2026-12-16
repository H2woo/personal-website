# 刘海川个人网站 · 交互轨道与 3D 机械手版

个人作品集当前迭代版本：首页采用环形文字轨道与可拖拽的 3D 机械手，并归档了各项目的真实运行截图与实现说明。

## 当前分支内容

- `index.html` / `styles.css` / `app.js`：单页首页（环形轨道排版 + Three.js 机械手 + 项目卡片）
- `assets/models/`：`mechanical-hand.glb`、`06.glb`、`mechanical-mesh.js`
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

## 其它分支

- `main`：六页站版本（`/about/`、`/projects/`、`/sports/`、`/ai-covers/`、`/contact/`、`/words/`），包含 Worker + D1 WordLab 代码。

## 待补资料

- 真实公开邮箱与微信
- 项目 05 / 06 的 3DM 源文件与说明
- AI 翻唱可公开播放的音频样例与授权
- Live2D 第三方素材及 DTCT 表情形象的公开授权确认
