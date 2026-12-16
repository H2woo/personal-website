# 项目 03 · 小智智能体配置与烧录 —— assets.bin 资源包归档

本目录归档了用户提供的小智固件资源包 `D:/Download/assets.bin` 的解析结果，以及可直接用于项目页展示的视觉素材。

> 编号说明：需求文档中项目 03 为「小智智能体配置与烧录」；本目录对应它。`project-03-ai-cover/` 是 AI 翻唱页的独立素材，两者不是同一个项目。

## 1. 文件性质

- 原文件：`D:/Download/assets.bin`，293,302 字节，修改时间 2025-12-01 12:17。
- 这是 **ESP32-S3 小智固件资源分区（assets partition）镜像**，不是可执行固件，也不含账号、token、Wi-Fi 配置或 MAC。扫描 `token / password / ssid / http / api / mac / wifi / key` 均为 0 命中。
- 拆包后共 **22 个资源**：21 个 120×120 动图表情 + 1 个 `index.json`。

## 2. 本目录内容

```text
project-03-xiaozhi-flash/
├── README.md               # 本文件：解析结果、资源结构与展示建议
├── index.json              # 包内描述文件（芯片、屏幕、主题、21 个情绪映射）
├── emoji-sheet.png / .webp # 21 个情绪表情总览图（1252×576，带英文名与中文标注）
└── emojis/
    └── emoji_*.gif × 21    # 可原样在网页 <img> 中播放的动画表情
```

### 展示素材说明

| 文件 | 内容 | 页面用法 |
| --- | --- | --- |
| `emoji-sheet.webp` | 21 个情绪机器人表情首帧总览，标注 `neutral / happy / … / confused` | 项目页主图，一眼说明「端侧表情资产」 |
| `emojis/*.gif` | 与 `index.json` 一一对应的 21 个 4 帧动画 | 可在页面上直接播动画，建议做 4~6 个（happy / thinking / surprised / sleepy 等） |
| `index.json` | 设备端资源索引 | 用于下面「配置事实」卡片，不必整份贴出 |

## 3. 解析出的配置（index.json）

| 字段 | 值 |
| --- | --- |
| `version` | 1 |
| `chip_model` | `esp32s3` |
| `hide_subtitle` | `false` |
| `display_config` | 240 × 240，RGB565，非单色 |
| `skin.light` | 文字 `#000000` / 背景 `#f8f7f7` |
| `skin.dark` | 文字 `#000000` / 背景 `#ffffff` |
| `emoji_collection` | 21 项：`name`（情绪）→ `file`（GIF） |

### 21 个情绪与文件对照

| 情绪 `name` | 中文 | 文件 | 情绪 `name` | 中文 | 文件 |
| --- | --- | --- | --- | --- | --- |
| `neutral` | 中性 | `emoji_cca4774e.gif` | `thinking` | 思考 | `emoji_615c5640.gif` |
| `happy` | 开心 | `emoji_75f0485e.gif` | `winking` | 眨眼 | `emoji_651815f6.gif` |
| `laughing` | 大笑 | `emoji_af57cf5f.gif` | `cool` | 耍酷 | `emoji_002259e3.gif` |
| `funny` | 搞笑 | `emoji_30d8cdba.gif` | `relaxed` | 放松 | `emoji_e0806c52.gif` |
| `sad` | 难过 | `emoji_2433abeb.gif` | `delicious` | 满足 | `emoji_ef0f50d8.gif` |
| `angry` | 生气 | `emoji_ee8aa37d.gif` | `kissy` | 亲亲 | `emoji_4d8181f7.gif` |
| `crying` | 哭泣 | `emoji_b18674d7.gif` | `confident` | 自信 | `emoji_fd08c35d.gif` |
| `loving` | 喜爱 | `emoji_0c5de689.gif` | `sleepy` | 困倦 | `emoji_2ddb1571.gif` |
| `embarrassed` | 尴尬 | `emoji_3531b98a.gif` | `silly` | 搞怪 | `emoji_fad3711d.gif` |
| `surprised` | 惊讶 | `emoji_1765e996.gif` | `confused` | 困惑 | `emoji_c3057e92.gif` |
| `shocked` | 震惊 | `emoji_0de8a767.gif` | | | |

每个 GIF 均为 `120×120`、4 帧，帧间隔约 380~1150 ms，文件约 13 KB。

## 4. assets.bin 二进制结构（实测解析）

```text
偏移 0x000  文件头 12 字节（小端）
            ├─ uint32 count = 22          # 资源条目数
            ├─ uint32 0x0000AB12 = 43794  # 用途未确认（非长度 / 非校验和）
            └─ uint32 293290              # 索引+数据区总长 = 文件大小 - 12
偏移 0x00C  条目表：连续 count 条，每条 44 字节
            ├─ char   name[32]            # 以 \0 补齐的文件名
            ├─ uint32 size                # 数据长度
            ├─ uint32 offset              # 相对数据区起点的偏移
            ├─ uint16 width               # 索引声明宽度（GIF 实际为 120）
            └─ uint16 height              # 索引声明高度（如 120，索引里写 160×120）
偏移 0x3D4  数据区（12 + 22 × 44 = 980）
            每条数据前有 2 字节标识 0x5A 0x5A（"ZZ"），随后是 GIF89a 或 JSON 正文；
            下一条 offset = 上一条 offset + size + 2。
```

拆包脚本（Python，仅标准库）：

```python
import struct, os, json

b = open("assets.bin", "rb").read()
count, _, total = struct.unpack("<III", b[:12])
entries, off = [], 12
for _ in range(count):
    raw = b[off:off + 44]; off += 44
    name = raw[:32].split(b"\0")[0].decode()
    size, offset, w, h = struct.unpack("<IIHH", raw[32:44])
    entries.append((name, size, offset, w, h))

base = 12 + count * 44
os.makedirs("xiaozhi-assets", exist_ok=True)
for name, size, offset, w, h in entries:
    blob = b[base + offset + 2: base + offset + size + 2]
    open(os.path.join("xiaozhi-assets", name), "wb").write(blob)

index = json.load(open("xiaozhi-assets/index.json", encoding="utf-8"))
print(index["chip_model"], len(index["emoji_collection"]))  # esp32s3 21
```

> 实测细节：GIF 取 `size` 字节（含 2 字节 `ZZ` 前缀则截掉 2 字节）即为完整文件；`index.json` 的数据实际比其 `size` 字段多 2 字节（需取 `size + 2`），否则会缺少结尾的 `}`。

## 5. 项目页可以怎么展示

需求文档对项目 03 的页面要求是「三步流程示意：配置 Agent → 绑定设备 → 烧录联动」，且不展示账号、验证码、激活码、token、MAC。现在可以在此基础上升级为有实物的版本：

1. **主视觉**：`emoji-sheet.webp` 作为项目 03 首图，配一句「21 个情绪表情资源，写入 ESP32-S3 的 assets 分区」。
2. **流程条**：`xiaozhi.me 配置 Agent → 导出 / 替换 assets.bin → 烧录至设备 → 设备端按 TTS 情绪切换表情`。
3. **配置卡片**（来自 index.json）：ESP32-S3 · 240×240 RGB565 · 21 种情绪 · 明暗两套主题色。
4. **动图演示**：直接引用 `emojis/*.gif` 做小尺寸循环播放（建议 4~6 个有情绪对比的，如 happy / thinking / surprised / sleepy），图片加 `loading="lazy"`。
5. **可选的代码块**：放上面的拆包脚本或 `index.json` 的 10 行节选，体现「不仅会烧录，也看得懂分包格式」。

注意：表情形象左上角带有 **DTCT** 标识，公开上线前请确认该形象与标识允许对外展示；页面不要展示控制台账号、设备激活码或 MAC。
