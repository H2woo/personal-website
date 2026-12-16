# 项目 02 · 小智语音 Live2D 数字人

> 本目录保存项目 02 的真实运行截图与实现流程说明，供个人网站「精选项目」页的内容编写、配图和后续维护使用。
> 素材来源：`D:\DTCT\7.23\cartoon-digital-human`（页面入口 `index.html`、前端 `js/`、唤醒词运行时 `wakeword_runtime/`）
> 记录时间：2026-12-16

---

## 1. 图片清单

| 文件 | 说明 | 尺寸 |
| --- | --- | --- |
| `connected.jpg` / `.webp` | 主图 · 已连接工作态（所有者提供的运行截图）：顶部「● 已连接」，档案馆数字人（T 模型）站在夜景海岸背景前，右侧对话流显示「正在连接服务器… → 连接成功，开始聊天吧~😊 → ⚠️ 摄像头启动失败，可能被浏览器限制」，底部为 设置 / 摄像头 / 挂断 / 录音中 | 1920 × 1055 |
| `main.png` / `.webp` | 主图备选 · 本次实际运行截取的待机态：同一模型与夜景背景，顶部「● 离线」，底部为 设置 / 摄像头 / 拨号 / 录音 | 1440 × 900 |
| `settings-device.png` / `.webp` | 设置弹窗 · 设备配置：设备 ID、客户端 ID、设备名称「小智原生数字人」、情绪表情、OTA 服务器地址、WebSocket 地址、视觉分析地址 | 1440 × 900 |
| `settings-skin.png` / `.webp` | 设置弹窗 · 数字人皮肤：模型下拉「档案馆数字人」+「切换背景」按钮 | 1440 × 900 |
| `settings-wakeword.png` / `.webp` | 设置弹窗 · 唤醒词：启用本地唤醒词、唤醒词服务地址 `ws://127.0.0.1:8014/wakeword-ws`、唤醒词列表（你好小智 / 你好小志 / 小爱同学 / 你好小鑫 / 你好小新）、应用唤醒词 | 1440 × 900 |
| `settings-mcp.png` / `.webp` | 设置弹窗 · MCP 工具管理：工具卡片（`self_camera_take_photo`、`self.get_device_status`）、参数数量、模拟返回、编辑/删除/添加新工具 | 1440 × 900 |

说明：

- `connected.jpg` 由所有者提供，是完成设备绑定后的真实页面状态。
- 其余截图由 Playwright + 本机 Chrome 访问本机已运行的 `http://127.0.0.1:8014/index.html` 产生：通过 localStorage 指定 `live2dModel=T`、`backgroundIndex=2`，等待模型加载完成（`#modelLoading` 隐藏）后截图；再点击底部「设置」依次切换 4 个标签页截图。
- 本次没有重新拉起 `start.py`（临时环境缺 `numpy`），访问的是本机已在运行的 8014 服务；页面功能与截图均为真实运行结果。
- 未绑定设备时点击「拨号」会触发 OTA 返回激活码，页面弹出「设备激活」弹窗（需在 xiaozhi.me 输入 6 位验证码绑定），因此待机态截图显示「离线」，没有伪造「已连接」界面。

---

## 2. 项目事实（可用于网站文案）

- **定位**：小智语音链路的本地数字人测试模块，提供本地测试页面、Live2D 前端交互、本地唤醒词运行时和事件桥，用来联调「语音唤醒 → OTA 取地址 → WebSocket 语音会话 → 数字人口型/动作」的完整链路。
- **前端能力**：
  - PIXI + Live2D Cubism 4 渲染，透明背景的 Live2D 角色叠加在可切换的全屏场景背景上；
  - 多模型：`T`（档案馆数字人，`model.model3.json`）、`hiyori_pro_zh`（春日）、`natori_pro_zh`（名取）、`test`，可在设置中切换并记住选择；
  - 三种背景：`images/1.png` 粉色卧室、`images/2.png` 夜景城市、`images/3.png` 夜景海岸（截图使用第 3 张）；
  - 语音对话：麦克风采集 + Opus 编码上传、接收 Opus 音频解码播放、字幕与对话流、录音/挂断、摄像头画面（可选）；
  - 口型驱动：按播放音量实时驱动嘴部参数；点击/双击角色触发动作；
  - MCP 工具：内置并可视化编辑工具清单，响应服务端下发的 MCP 工具调用并回传模拟结果；
  - 本地唤醒词：浏览器订阅本地唤醒事件桥，命中唤醒词自动拨号。
- **后端/运行时**：`start.py` 启动 Python 本地服务（端口 8014），同时承担静态文件服务、`/health`、`/wakeword-ws` 事件桥、`/xiaozhi-ws` 小智 WebSocket 反向代理；`wakeword_runtime` 用 `sherpa-onnx` 做本地关键词检测。
- **公开链接**：暂无公开仓库（内部仓库 `git.dtct.net:3443/Lhc/Digital-image.git`、`gitee.com/ch1l/shidanganguanshuziren.git`）。

---

## 3. 实现流程

### 3.1 端到端链路

```text
麦克风（sherpa-onnx 本地唤醒词）
        │ 命中「你好小智」等唤醒词
        ▼
wakeword_runtime 事件桥  ── /wakeword-ws ──▶  前端 wakeword-bridge.js
                                                    │ 自动拨号 dial()
                                                    ▼
                                     POST OTA（api.tenclass.net/xiaozhi/ota/）
                                       ├─ 未绑定 → 返回 activation.code → 弹出 6 位验证码激活弹窗
                                       └─ 已绑定 → 返回 websocket.url + token
                                                    │ 同源 /xiaozhi-ws
                                                    ▼
                                    本地 Python 反向代理 ──▶ wss://api.tenclass.net/xiaozhi/v1/
                                                    │  WebSocket 文本/二进制协议
                                                    ▼
                       hello → listen start/stop → stt / llm / tts / audio / mcp
                                                    │
                              ┌─────────────────────┴─────────────────────┐
                              ▼                                           ▼
                     Opus 音频解码播放（Web Audio）              字幕 / 对话消息
                              │ AnalyserNode 频谱
                              ▼
                     Live2D 口型参数（ParamMouthOpenY / ParamMouthForm…）
```

### 3.2 页面与 Live2D 渲染（`js/app.js`、`js/live2d/live2d.js`）

- 入口 `index.html` 依次加载 `pixi.js`、`live2dcubismcore.min.js`、`cubism4.min.js`、`live2d.js`、`libopus.js`，再由 ES Module `js/app.js` 初始化：UI 控制器 → Opus 编解码 → 音频播放器 → MCP 工具 → 唤醒事件监听 → 麦克风/摄像头可用性检查 → Live2D → 隐藏加载层。
- `Live2DManager` 用 `PIXI.Application`（透明画布、按 `devicePixelRatio` 适配）创建舞台，从 `resources/<模型>/runtime/<model3.json>` 加载模型（`PIXI.live2d.Live2DModel.from`），缩放 0.5、水平居中、垂直位于 55% 处。
- 模型映射表：`T → model.model3.json`、`hiyori_pro_zh → hiyori_pro_t11.model3.json`、`natori_pro_zh → natori_pro_t06.model3.json`、`test → test.model3.json`；当前模型存 `localStorage.live2dModel`，切换时销毁旧模型、加载新模型并更新设置下拉框。
- 背景轮换：`backgroundImages = ['1.png','2.png','3.png']`，`switchBackground()` 循环切换并写入 `localStorage.backgroundIndex`，首屏初始化时读取恢复。
- 角色交互：PIXI 命中检测单击/双击 Head/Face/Body，分别触发 `Tap` / `Flick` 动作；若数据通道打开还会把 `{type:'live2d', event, area}` 发给服务端。
- 口型驱动（`animateMouth()`）：TTS 播放期间标记 `isTalking`，每帧从播放器的 `AnalyserNode.getByteFrequencyData()` 取平均音量并归一化到 0–1，按模型独立配置的阈值（low/high）、幅度、最小/最大值映射成嘴部参数，再做上升快（0.3）、下降慢（0.1）的平滑；支持 `ParamMouthOpenY`、`ParamMouthForm`、`ParamMouthForm2` 等不同模型参数（如 T 模型用 `ParamMouthForm`，阈值 0.1/0.4、幅度 2.0）。

### 3.3 语音与协议（`js/core/`）

- **采集与编码**：`core/audio/recorder.js` 通过 `getUserMedia` 取麦克风，`libopus.js`（WASM Opus）编码为 16kHz 单声道 Opus 帧，经 WebSocket 二进制帧发送；非安全上下文（非 HTTPS/localhost）会禁用麦克风。
- **播放**：`core/audio/player.js` 用 Web Audio 解码/播放服务端下发的 Opus 音频，并暴露 `AnalyserNode` 给 Live2D 做音量分析。
- **连接**：`ota-connector.js` 先 `POST` OTA 地址（默认 `https://api.tenclass.net/xiaozhi/ota/`），请求体为设备板卡信息（application/board/flash 等），带 `Device-Id`（MAC）与 `Client-Id`（UUID）请求头。
  - 返回 `activation.code` → 派发 `xiaozhi-activation` 事件，页面弹出「设备激活」弹窗，显示 6 位验证码并引导到 xiaozhi.me 绑定；
  - 返回 `websocket.url + token` → 拼上 `authorization=Bearer …`、`device-id`、`client-id`、`protocol-version=1` 建立连接；当目标主机是 `api.tenclass.net` 且页面不是 `file://` 时，改连同源 `/xiaozhi-ws`，由本地 Python 服务代理到 `wss://api.tenclass.net/xiaozhi/v1/`（规避浏览器跨域与混合内容限制）。
- **协议消息**：`core/network/websocket.js` 处理 `hello`（声明 `transport: websocket`、`mcp: true` 并取回 `session_id`）、`listen`（start/stop，含录音模式）、`stt`（识别文本）、`llm`（回复草稿）、`tts`（开始/句子/结束，驱动口型与字幕）、`audio`（二进制音频帧）、`mcp`（服务端下发工具调用，前端 `core/mcp/tools.js` 执行并回传 JSON-RPC 结果）。
- **MCP 工具**：`js/config/default-mcp-tools.json` 内置工具定义（如 `self_camera_take_photo` 调用设备相机拍照、`self.get_device_status` 返回音量/屏幕/电量/网络等模拟状态），可在「设置 → MCP 工具」新增、编辑、删除并配置参数与模拟返回；工具调用走 WebSocket `mcp` 消息。

### 3.4 本地运行时与唤醒词（`start.py`、`wakeword_runtime/`）

- `start.py`：读取 `wakeword_runtime/config.json`，创建 `TestRuntimeHttpServer`（端口 8014）和 `TestRuntimeApplication`，初始化插件后 `serve_forever()`；唤醒词启动失败只打印警告，页面服务仍可用。支持通过事件桥消息 `restart_wakeword_service` 热重启唤醒词插件。
- HTTP 服务（`wakeword_runtime/runtime/http_server.py`）：
  - 静态文件：`index.html`、`js/`、`css/`、`images/`、`resources/`；
  - `GET /health` → `{"status":"ok"}`；
  - `WS /wakeword-ws` → 唤醒事件桥，连接后先发 `ready` 与当前唤醒词配置，随后广播 `detected` 事件，并接收页面下发的配置/重启请求；
  - `WS /xiaozhi-ws` → 校验 `token/device-id/client-id` 参数后与 `wss://api.tenclass.net/xiaozhi/v1/` 建立上游连接并双向转发帧。
- 唤醒词插件（`wakeword_runtime/plugins/` + `core/`）：
  - `MicrophoneListener` 用 `sounddevice` 按 16kHz / 单声道采集 PCM，加入内部队列；
  - `WakewordDetector` 用 `sherpa-onnx.KeywordSpotter`（模型目录 `wakeword_runtime/models`：`tokens.txt`、`encoder.onnx`、`decoder.onnx`、`joiner.onnx`），关键词由中文唤醒词经 `pypinyin` 转拼音生成 `keywords.txt`；当前配置：CPU、4 线程、`max_active_paths=2`、`keywords_score=1.8`、`keywords_threshold=0.1`、冷却 1.5 秒；
  - 命中后 `EventBridge.publish_detected()` 广播唤醒词，前端 `core/network/wakeword-bridge.js` 收到后调用拨号流程（带重连退避与短时间防抖）。
- 页面「设置 → 唤醒词」可直接改服务地址、启用状态与唤醒词列表（一行一个），并一键「应用唤醒词」通知运行时重启。
- 依赖见 `wakeword_runtime/requirements.txt`：`sherpa-onnx==1.12.29`、`sounddevice>=0.4.4`、`pypinyin==0.55.0`、`websockets>=15.0,<16.0`；另外运行时需要 `numpy`。

---

## 4. 目录速查

| 路径 | 作用 |
| --- | --- |
| `index.html`、`css/index.css` | 页面骨架与视觉样式（顶部状态、角色画布、对话流、底部控制条、设置弹窗） |
| `js/app.js` | 应用入口与初始化编排 |
| `js/live2d/live2d.js` | PIXI + Cubism4 模型加载/切换、口型、动作、命中交互 |
| `js/ui/controller.js` | 界面状态、拨号、对话消息、设置面板、背景/模型切换 |
| `js/core/network/ota-connector.js` | OTA 请求、激活码处理、WebSocket 地址拼装与代理选择 |
| `js/core/network/websocket.js` | 小智 WebSocket 协议收发与状态机 |
| `js/core/network/wakeword-bridge.js` | 订阅本地唤醒事件并自动拨号 |
| `js/core/audio/`、`js/utils/libopus.js` | 麦克风采集、Opus 编解码、音频播放与分析 |
| `js/core/mcp/tools.js`、`js/config/default-mcp-tools.json` | MCP 工具定义与执行 |
| `js/config/manager.js` | 设备 MAC / 客户端 UUID 生成与校验、配置持久化 |
| `wakeword_runtime/` | Python 唤醒词运行时：HTTP/WS 服务、反向代理、事件桥、sherpa-onnx 检测器 |
| `resources/<模型>/runtime/` | Live2D Cubism 4 模型文件（`.model3.json`、`.moc3`、纹理、物理/表情） |
| `images/1.png`–`3.png` | 可切换的三张场景背景 |
| `live2d-automation/` | 外部克隆的 Live2D 模型自动化仓库（已 gitignore，不入库） |

---

## 5. 已知限制（写文案时避免夸大）

- **连接依赖设备绑定**：首次拨号需用 OTA 返回的 6 位激活码在 xiaozhi.me 完成绑定，之后才能建立语音会话；本机未绑定，因此没有本地「已连接」截图，`connected.jpg` 为所有者提供。
- **唤醒词模型未随仓库提供**：`wakeword_runtime/config.json` 指向 `models` 目录，需要按部署环境另行准备 `tokens.txt / encoder.onnx / decoder.onnx / joiner.onnx`，否则启动时会提示唤醒词服务启动失败（页面仍可用）。
- **浏览器权限**：麦克风/摄像头需要 HTTPS 或 localhost；摄像头还需要设备绑定后才可用，否则页面会提示「摄像头启动失败，可能被浏览器限制」。
- **角色与背景素材授权**：`T`（档案馆数字人）、`hiyori`、`natori` 模型及三张背景图可能涉及第三方 Live2D / 插画许可，公开展示前应确认可用范围。
- **定位**：该项目是本地测试/联调页面，不是面向公网的多用户服务；没有账号体系，设备 MAC 与 Client-Id 为本地生成并保存在浏览器中。

---

## 6. 本地启动速查

```bash
# 1. 安装运行时依赖（建议 Python 3.10）
pip install -r wakeword_runtime/requirements.txt
pip install numpy

# 2. 启动本地服务（静态页面 + 事件桥 + 小智代理）
python start.py

# 3. 浏览器访问
http://127.0.0.1:8014/index.html
```

相关地址：健康检查 `http://127.0.0.1:8014/health`、唤醒事件桥 `ws://127.0.0.1:8014/wakeword-ws`、小智代理 `ws://127.0.0.1:8014/xiaozhi-ws`。
