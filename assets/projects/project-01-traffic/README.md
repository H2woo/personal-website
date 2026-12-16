# 项目 01 · 宁波交通执法案件采集与审核系统

> 本目录保存项目 01 的真实运行截图与实现流程说明，供个人网站「精选项目」页的内容编写、配图和后续维护使用。
> 素材来源：`D:\desktop\宁波交通执法队\ningbo_traffic_judge`（React + Ant Design 管理端 / FastAPI 后端）与 `D:\desktop\宁波交通执法队\app\mobile`（antd-mobile 移动端）。
> 记录时间：2026-12-16

---

## 1. 图片清单

| 文件 | 说明 | 尺寸 |
| --- | --- | --- |
| `mobile-capture.png` / `.webp` | 主图 · 移动端「现场采集」向导，车辆现场照片 1/6，已添加 1 张带水印的现场照片 | 780 × 1688（390×844 @2x） |
| `backend-review.png` / `.webp` | 主图 · 后台「案件审核工作台」，案件 `甬路政待〔2026〕0819001`，左侧 7 份证据材料与置信度、右侧结构化字段与来源 | 1440 × 900 |
| `mobile-capture-gps.png` / `.webp` | 备选 · 同一采集页，右上角带 `📍 GPS: 29.8683, 121.5440` 浮层（实测浮层会压住步骤副标题） | 780 × 1688 |
| `backend-review-modal.png` / `.webp` | 备选 · 审核页点开「查看所选证据」后的全屏证据对照视图（图片 + 材料类型 + 置信度 + 拍摄时间 + 采集设备） | 1440 × 900 |

截图由 Playwright + 本机 Chrome 真实操作产生：

- 移动端：`officer / Officer@123` 登录 → 首页「现场采集」→ 点击「点击拍摄 / 选择照片」→ 上传 `images/测试案件输入-一致版/车辆现场.png` → 等待压缩、水印、预览生成 → 截图。
- 后台：`reviewer / Review@123` 登录 → 案件管理 → 点击案号 `甬路政待〔2026〕0819001` 进入审核页 → 截图；再点「查看所选证据」截备选图。
- 截图中的案件、车辆、人员均为该项目的种子演示数据，不含真实当事人信息。

---

## 2. 项目事实（可用于网站文案）

- **定位**：面向交通执法现场的「移动采集 + OCR 识别 + 人工审核 + 归档导出」案件管理系统。
- **组成**：
  - 移动端：React 19 + antd-mobile + Vite，仅服务基层执法人员（`officer`），负责现场拍照、GPS、水印、提交并查看识别进度；
  - Web 管理端：React + TypeScript + Ant Design，服务管理员（`admin`）和审核负责人（`reviewer`），负责案件列表、证据与字段对照审核、电子签名、归档、法规库与 64 列 Excel 导出；
  - 后端：FastAPI + SQLite + 本地文件存储，提供 `/api/*` JSON 接口、会话认证（三级角色）、后台生成任务。
- **已验证的页面能力**：案件工作台、案件查询/筛选/风险展示、证据与结构化字段对照审核（字段置信度/来源/冲突提示）、重量规则计算、违法事实与法规依据草稿、电子签名与归档、证据中心、法规规则库、64 列模板导出。
- **公开链接**：https://gitee.com/zhangzibao/ningbo_traffic_judge

---

## 3. 实现流程

### 3.1 端到端主流程

```text
执法人员(移动端)                        后端 FastAPI                          审核负责人(Web 端)
─────────────────                     ─────────────────                    ──────────────────
登录 / 首页看板
  └─ 现场采集 IntakeWizard
       ├─ 浏览器定位 GPS
       ├─ 按材料逐项选图/拍照
       │    └─ canvas 压缩 ≤1920px + 水印
       └─ POST /api/cases/intake ──▶ 建案件(状态:识别中)
                                       └─ 后台任务 _process_case_generation
                                            ① OCR 识别与字段提取
                                            ② 材料一致性校验
                                            ③ 重量规则计算
                                            ④ 法规知识库匹配
                                            ⑤ 模板字段映射
                                       ┌─────────────────────────┐
                                       ▼                         ▼
                                   generation_steps 进度       review_fields / evidence
                                                                  │
                                          案件列表/审核工作台 ◀────┘
                                             ├─ 证据对照 + 字段确认/修改
                                             ├─ 保存草稿 / 生成事实草稿
                                             ├─ 提交审核 → 电子签名 → 归档
                                             └─ 导出 Excel（64 列模板）
```

### 3.2 移动端现场采集（`app/mobile/src/pages/Intake.tsx`）

固定 6 类材料，前 4 项必拍、后 2 项可跳过：

1. 车辆现场照片（必拍）—— 车头、车尾、货箱多角度；
2. 行驶证（必拍）；
3. 驾驶证 + 身份证（必拍）；
4. 超限检测单（必拍）；
5. 卸货复检单（可选）；
6. 现场笔录（可选）。

每一步可添加多张图片：选择文件后先 `compressImage`（canvas 等比缩放到最大宽 1920、JPEG 0.85）再 `addWatermark`（左上角半透明白底信息框，写「案件：待生成 / 时间 / GPS」），转成 `File` 后暂存并显示缩略图预览。全部必拍项完成后点「提交生成 AI 识别」，以 `multipart/form-data` 调 `POST /api/cases/intake`，字段 `files`（多图）+ `metadata`（JSON：`officer / team / unit / occurredAt / location`）+ `generationConfig`，成功跳转 `/generation/:caseId` 轮询识别进度。

### 3.3 GPS 定位

- 进入采集页时 `navigator.geolocation.getCurrentPosition` 取一次坐标（`timeout: 5000`，失败静默忽略，无 `watchPosition`、无逆地理编码）。
- 坐标有两个落点：
  1. 烧录进照片水印：`GPS：lat,lng`（5 位小数；失败显示「GPS 未获取」）。仅画进像素，不写 EXIF。
  2. 随 `metadata.location` 提交：`GPS lat, lng`（4 位小数），后端写入 `review_fields` 的「案发地点」字段（状态 `confirmed`、置信度 100、来源 `人工补充`）。
- 经纬度原始数值不入库；浏览器 Geolocation 需 HTTPS 或 localhost；审核页里「终端 GPS」来源及「GPS 定位成功」审计是种子演示数据。

### 3.4 视觉识别流程（后端 `_process_case_generation`，`backend/app.py` / `backend/services.py`）

五阶段，每阶段写 `generation_steps` 与 `audit_logs`，案件进度 25 → 50 → 60 → 75 → 90 → 100：

1. **OCR 识别与字段提取**（`_recognize_with_fallback`）
   - 优先调用独立内网服务：`POST {TRAFFIC_OCR_BASE_URL}/api/v1/extract`（默认 `http://10.10.200.244:18081`，默认超时 180s，可选 Bearer `TRAFFIC_OCR_API_KEY`），`multipart` 传 `files` + `caseId`。
     - 该服务（不在本仓库）按设计文档为 **PaddleOCR-VL-1.6-0.9B + vLLM（OpenAI 兼容，GPU L20）+ 规则式分类与正则字段抽取**，返回每份材料的 `imageName / documentType / documentConfidence / fields / rawText`。
     - 后端 `extract_traffic_ocr_fields()` 归一化：`TRAFFIC_OCR_FIELD_MAP` 映射字段（如 `grossWeight→totalWeight`、`overLimitTonnage→overloadWeight`、`checkPlace→location`）；数值正则抽数；车牌 `normalize_plate_no`；同一字段按「来源优先级 + 置信度」取值（`TRAFFIC_OCR_SOURCE_PRIORITY`），同值多来源合并 `sources`。
   - 失败 / 未提取到字段 / 停用时**自动降级**到 DTCT 多模态模型（OpenAI 兼容 `DTCT_BASE_URL`，默认 `https://weiapp.dtctcn.com/chatbot/v1`，模型 `Qwen3.6-27B`，密钥仅后端环境变量 `DTCT_API_KEY`）。
     - `recognize_case_images()`：多图 base64 一次性发送，`temperature=0`，提示词强制按证件标题/版式/字段标签/印章判断材料类型（不得依赖文件名），输出 `fields` + `documentTypes`（每份材料各自字段，冲突分别保留）；对分类置信度 ≥70 的行驶证/驾驶证/身份证再单图定向二次识别补字段。
   - 落库：`review_fields` 写值、状态（置信度 ≥90 `confirmed`，否则 `warning`，无值 `missing`）、置信度、来源；`human_modified=1` 的字段不被识别覆盖。`evidence` 按材料置信度 ≥70 标 `已识别`，否则 `需确认`，并保存 `ocr_engine / ocr_raw_text / ocr_result_json`。
2. **材料一致性校验** `validate_material_consistency()`：仅比对 5 个主体字段（车牌、车辆类型、驾驶员、证件号、所有人），按角色分组不混比；归一化后多值 → 字段 `conflict` 并写 `conflict_value`；单值多来源 → 通过；单来源 → 提示不足（置信度 <70 不参与）。
3. **规则计算**：`overloadWeight = totalWeight − approvedWeight`，`overloadRate = overloadWeight / approvedWeight × 100`，写为 `confirmed / 100 / 规则引擎计算`，并回写 `cases` 汇总列。
4. **法规知识库匹配**：用已识别字段文本对启用知识条目打分（类别命中 4 分 + 关键词命中累加），取 Top4 写入「违反条款」「处罚依据」，状态 `warning` 待人工确认。
5. **模板字段映射**：审核字段映射到 `cases` 主表列，计算未决问题数，状态置为 `待审核` 或 `待补充`。

另有独立接口 `generate_case_facts()`：把已识别字段发给文本模型生成客观「违法事实」草稿（禁止补充输入中不存在的实体，只输出 `{"facts":"..."}`），需要配置模型密钥。

### 3.5 后台审核与留痕（`src/components/ReviewPage.tsx`）

- 左侧证据栏：每份材料缩略图、类型、置信度；可「查看所选证据」全屏对照原图与元数据（文件名、类型、状态、置信度、拍摄时间、采集设备、原图校验）。
- 右侧「案件信息」：分组字段（案件基本信息 / 车辆与人员 / 检测与装载 / 违法事实与处理建议），显示置信度、来源、冲突值与缺失提示，支持编辑、确认、按来源定位证据。
- 操作：保存草稿、重新生成、校验、提交审核（必填未确认拦截）、电子签名（绑定字段与证据清单摘要）、归档（只读）、导出 Excel。

---

## 4. 接口速查

| 方法 | 路径 | 用途 |
| --- | --- | --- |
| POST | `/api/auth/login` | 账号密码登录，返回用户与 12 小时会话 Cookie |
| POST | `/api/cases/intake` | 移动端多图 + metadata 建案并触发后台生成任务 |
| GET | `/api/cases/{id}/generation` | 查询五阶段识别进度 |
| GET / PUT | `/api/cases/{id}/review` | 读取 / 保存审核字段与草稿 |
| GET | `/api/evidence`、`/api/evidence/{id}/file` | 证据列表与原始文件 |
| GET | `/api/cases/{id}/export` | 64 列模板 Excel 导出 |

---

## 5. 已知限制（写文案时避免夸大）

- 本地运行未配置 `DTCT_API_KEY`，内网 OCR 服务也不可达，因此实时识别无法在本机触发；现有页面中的识别结果是种子案件数据。
- `docs/PaddleOCR混合识别架构与L20性能评估.md` 中的图片预处理、EXIF 纠偏、哈希缓存、本地版式分类器为设计方案，当前代码未实现；预处理仅移动端 canvas 压缩与水印。
- 移动端 GPS 只有一次性定位，无精度、无逆地理编码、无防篡改签名；HTTPS/localhost 之外不可用。
- 登录为本地 SQLite 账号密码 + Cookie 会话，面向演示与内网使用，未接统一身份认证。
