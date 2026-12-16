# 项目 03 · AI 翻唱工作台（MSST 干声提取 + Seed-VC 音色转换）

> 本目录保存项目 03 的运行截图与实现流程说明，供个人网站「AI 翻唱 / 精选项目」页的内容编写、配图和后续维护使用。
> 素材来源：
> - 干声提取：`E:\Application\DDSP\MSST-GUI-1.3.0\MSST-GUI-1.3.0`（MSST-GUI / Music-Source-Separation-Training）
> - 音色转换 / 翻唱工作台：`E:\Application\seed-vc\Seed-VC-V2.0\Seed-VC-V2.0`（Seed-VC + 自定义 `cover_studio.py`）
> 记录时间：2026-12-16

---

## 1. 图片清单

| 文件 | 说明 | 尺寸 |
| --- | --- | --- |
| `cover-studio.png` / `.webp` | 主图 · 本次实际启动 `cover_studio.py` 后截取的「一键翻唱工作台」首页：整首歌曲 + 参考音频上传区、分离参数（默认 BS-RoFormer 1296、峰值保护开启）、Seed-VC 参数（默认 F0 开启、30 步、CFG 0.7、参考 12 秒）、混音参数折叠区、开始按钮与输出/下载区 | 1440 × 1434 |

说明：

- 截图由 Playwright + 本机 Chrome 访问 `http://127.0.0.1:7861/` 实时截取，仅打开页面、未提交任务，页面上的默认值与 `cover_studio.py` 中 `gr.Blocks` 定义一致。
- MSST-GUI 本体是 Qt5 桌面程序（`msst_gui.exe`），目录里的 `images/` 为空、没有现成界面截图，本次未强行截取；对网站而言，「一键翻唱工作台」这一张已能代表整条链路。
- 目录里已有作者真实跑完的成品：`Seed-VC.../cover_studio_outputs/20261104_150239_One_Direction_-_What_Makes_You_Beautiful/final/cover.wav`（44.1 kHz 双声道，约 199 秒）与 `cover.mp3`；音频未复制进本目录，是否放到网站上由你决定（涉及歌曲与声线授权）。

---

## 2. 项目事实（可用于网站文案）

- **定位**：一条面向「整首歌 → 提取干声 → 转换音色 → 重混成品」的 AI 翻唱流水线，把两个开源项目串成一个零门槛的本地 Web 工作台。
- **两条腿的分工**：
  - **MSST-GUI（干声提取）**：基于 Music-Source-Separation-Training（ZFTurbo）的 Qt5 推理 GUI，底层按顺序调用 `inference.py` / `inference_modified.py`，用 BS-RoFormer / Mel-Band RoFormer 等模型把歌曲拆成人声、伴奏、去和声/合唱、去混响、去噪等音轨；自带模型配置编辑器与预设系统，支持 TTA（三倍耗时换质量）和 `--force_cpu`。
  - **Seed-VC（音色转换）**：开源零样本语音/歌声转换模型，仅需 1~30 秒参考音频即可克隆音色；在本项目中加了 **一键翻唱工作台** `cover_studio.py`，用 Gradio 暴露整条流程，再用专用 44.1 kHz 歌声推理进程跑 F0 条件的 Seed-VC V2 模型。
- **技术栈**：Python、PyTorch、Gradio 5.4、FFmpeg、librosa / soundfile、transformers（Whisper）、CAMPPlus、RMVPE、BigVGAN、DiT/UViT 流匹配（Flow Matching / CFM）、BS-RoFormer / Mel-Band RoFormer；模型权重约 11 GB+（MSST `pretrain/`），另有 Seed-VC 的 HF 缓存与独立 Python 运行时 `walkingwithai/`。
- **公开链接**：MSST-GUI：https://github.com/AliceNavigator/Music-Source-Separation-Training-GUI ；Seed-VC：https://github.com/Plachtaa/Seed-VC ；上游 MSST：https://github.com/ZFTurbo/Music-Source-Separation-Training

> 一个需要说明的点：Seed-VC 官方仓库目前只发布推理代码与预训练权重，README 的 TODO 里「自定义数据训练代码」仍未勾选（这套流程是零样本推理，不需要训练）。真正带训练脚本（`train.py` / `train_accelerate.py` / `dataset.py`）的是 MSST 仓库，但翻唱流程仍然只用了它的推理脚本。如果文案想写「训练」，建议写成「用预训练模型做推理与微调探索」，避免表述成“自己训练了模型”。

---

## 3. 实现流程

### 3.1 端到端链路

```text
上传：整首歌曲 + 10~15 秒干净参考音频
        │ ffmpeg 统一转 44.1 kHz / 双声道 / PCM24 WAV
        ▼
① MSST 人声分离（默认 BS-RoFormer 1296，可换 Mel-Band Kim）
   ├─ stems/xxx_Vocals.wav
   └─ stems/instruments/xxx_instrumental.wav
        │ 峰值保护：超过 -1 dBFS 自动压低（防破音/电音）
        ▼
②（可选）去除合唱/伴唱：Mel-Band RoFormer Karaoke（aufr33 viperx）
   ├─ 主唱 _karaoke.wav → 继续送 Seed-VC
   └─ 合唱/伴唱 → backing/instruments/
        ▼
③（可选）轻柔去混响：dereverb_mel_band_roformer_less_aggressive_anvuew
   └─ _noreverb.wav
        │
        ▼
④ Seed-VC 音色转换（F0 开启时走 44.1k 专用进程 fast_worker）
   ├─ Whisper 内容编码 + CAMPPlus 音色 + RMVPE 音高 + DiT/UViT 流匹配 + BigVGAN 解码
   └─ converted/converted_vocal.wav
        │ 峰值保护（可选）
        ▼
⑤ 混音：转换人声 + 原始伴奏（可调双方增益 dB）
   └─ final/raw_mix.wav
        ▼
⑥ 母带：ffmpeg loudnorm I=-14 LUFS / TP=-1 → final/cover.wav
        ▼
⑦ 导出：libmp3lame 320 kbps → final/cover.mp3
```

### 3.2 MSST 干声提取

**入口与配置**

- 日常用法：双击 `msst_gui.exe`（Qt5 GUI），或运行 `inference_menu.py`（旧版交互菜单），核心都是拼接参数后调用 `inference.py`。
- 模型清单在 `model_config_zh.json`，按四类模块组织，每个模型配了「完整配置」和「-fast 配置」两套 YAML：
  - `vocal_models`（人声分离）：`MelBandRoformer_kim`（首选，音色最完整但较慢）、`model_bs_roformer_ep_368_sdr_12.9628`（1296，稳定）、ep_317（SDR 略高但可能带高频噪声）、`bs_roformer_vocals_resurrection_unwa`（低频串音少但电平波动大，送 SVC 慎用）；
  - `kara_models`（去和声/合唱）：`mel_band_roformer_karaoke_aufr33_viperx_sdr_10.1956`（激进）、`..._becruily`（首选，较稳）；
  - `reverb_models`（去混响/和声）：`dereverb_mel_band_roformer_anvuew_sdr_19.1729`（SDR 最高）、`..._less_aggressive_anvuew_sdr_18.8050`（更保守）、bs 系去混响等；
  - `denoise_models`（降噪）：`denoise_mel_band_roformer_aufr33_sdr_27.9959` 通常版 / aggressive 版。
- `presets/` 存常用链式预设：`提取干声.json`（1296 + karaoke aufr33 + 轻柔去混响，快速模式）、`推荐_人声优先.json`、`推荐_去和声.json`、`推荐_干声去混响.json`。GUI 支持上下箭头 + 回车配置模块，按从上到下的顺序串行执行，前一个模块的输出目录作为后一个模块的输入；输入统一放 `input/`。

**推理核心（`inference_modified.py`，相比上游只做了两处小改：提前创建 `instruments/` 目录、把伴奏写入 `instruments/` 子目录并打印路径）**

1. `get_model_from_config(model_type, config_path)` 按 YAML 构建模型（支持 `bs_roformer`、`mel_band_roformer`、`mdx23c`、`scnet`、`bandit`、`demucs4ht` 等），`torch.load(..., weights_only=True)` 加载 `--start_check_point` 权重，按 `--device_ids` 放到 GPU（无 CUDA 时可 `--force_cpu`）；
2. `librosa.load(path, sr=44100, mono=False)` 读入整曲，单声道自动复制成立体声；
3. 按配置里的 `inference` 参数决定是否标准化；`--use_tta` 时把「原信号 / 声道反转 / 极性反转」三路分别 `demix()` 预测再反变换平均（三倍耗时，减少噪声）；
4. `--extract_instrumental` 时用「原混音 − 人声」反相得到 `instrumental` 伴奏轨；
5. 写文件：人声写 `<store_dir>/<name>_vocals.wav`，伴奏写 `<store_dir>/instruments/<name>_instrumental.wav`；默认 `subtype='FLOAT'`（浮点 WAV，这正是需要峰值保护的原因），`--flac_file` 时改输出 FLAC（PCM_16/24）；
6. `archive.py` 提供一键归档：把 `separation_results / karaoke_results / deverb_results / denoise_results / input` 移到 `archive/<时间戳>/`，重名自动加时间后缀，并清空 `input/`，方便跑下一轮。
7. 本目录已有一次真实分离结果：`input/The Chainsmokers, ROZES - Roses.mp3` → `separation_results/..._Vocals.wav` 与 `instrumental/`。

### 3.3 Seed-VC 音色转换（包含本项目的定制）

**Seed-VC V2.0 模型结构（推理时加载）**

| 模块 | 作用 |
| --- | --- |
| Whisper encoder | 提取源音频的语音内容特征（去掉 decoder，只做内容编码；长音频按 30 秒窗口、5 秒重叠分块） |
| CAMPPlus | 从参考音频 80 维 Fbank 提取 192 维说话人音色向量（style） |
| RMVPE | 提取源/参考音频 F0 基频；歌声转换 `--f0-condition` 时把音高作为条件，可自动按中位数对齐整体音高或按半音移调 |
| Length regulator | 根据目标帧长和 F0 调节内容特征的时长/音高 |
| DiT / UViT + CFM | 在梅尔频谱上用 Flow Matching（条件流匹配）从噪声生成目标频谱，支持 `--diffusion-steps` 与 `--inference-cfg-rate` |
| BigVGAN | 44.1 kHz（歌声）/ 22.05 kHz（语音）声码器，把梅尔频谱还原成波形 |

- 原版入口 `app.py`（Gradio 7860）/ `inference.py`（命令行）/ `real-time-gui.py`（实时变声）；模型通过 `load_custom_model_from_hf` 从 HuggingFace（`Plachta/Seed-VC`、`funasr/campplus`、`lj1995/VoiceConversionWebUI` 的 rmvpe、`nvidia/bigvgan_v2_44khz_128band_512x`）加载并缓存在 `models/` / `checkpoints/`，支持 `HF_HUB_OFFLINE=1` 离线启动。

**本项目新增的「一键翻唱工作台」**（`cover_studio.py`，798 行）

- 启动：`一键翻唱.bat` / `一键翻唱-离线启动.bat` 设置 `HF_HOME`、`TRANSFORMERS_CACHE`、`PATH` 后运行 `walkingwithai/python.exe cover_studio.py --port 7861`，浏览器打开 `http://127.0.0.1:7861`。
- 页面参数与默认值：
  - 分离：`BS-RoFormer 1296（稳定，推荐）`（对应 `bs_roformer` + `configs/model_bs_roformer_ep_368_sdr_12.9628(-fast).yaml` + `pretrain/model_bs_roformer_ep_368_sdr_12.9628.ckpt`，也可切到 `Mel-Band RoFormer Kim`）；快速分离关、TTA 关、轻柔去混响关、峰值保护开（-1 dBFS）、去除合唱/伴唱关；
  - Seed-VC：扩散步数 30（10~100）、Inference CFG 0.7、语速/长度 1.0、启用 F0 音高条件开、自动调整整体 F0 关、参考音频使用长度 12 秒（5~25）、移调 0 半音；
  - 混音：人声增益 0 dB、伴奏增益 0 dB、最终响度标准化 -14 LUFS 开。
- **`run_cover()` 编排**（全程用 `subprocess` 调子进程，读取 stdout 实时回传 Gradio 进度，`JOB_LOCK` 保证同时只跑一个任务，队列并发 1）：
  1. **输入整理**：`_convert_input` 用内置 ffmpeg 把歌曲与参考音频统一为 44.1 kHz 双声道 PCM24 WAV；
  2. **人声分离 `_separate`**：调用 MSST 的 `env/python.exe inference_modified.py --model_type ... --start_check_point ... --input_folder ... --store_dir stems --extract_instrumental --disable_detailed_pbar --config_path ...`，可选 `--use_tta`；进度 0.04→0.44；
  3. **峰值保护 `_limit_peak`**：读取 WAV，若峰值超过 `10^(-1/20)` 就等比例压到 -1 dBFS，写 `_peak_safe.wav`（分离模型可能输出 >0 dBFS 浮点音频，不处理会在播放/转码时硬削波）；
  4. **（可选）去合唱 `_remove_backing_vocals`**：再次调用 MSST 脚本，模型固定为 `mel_band_roformer` + `pretrain/mel_band_roformer_karaoke_aufr33_viperx_sdr_10.1956.ckpt`，主唱进入 `_karaoke.wav`，合唱/伴唱进入 `instruments/`，进度 0.44→0.54；
  5. **（可选）轻柔去混响 `_dereverb`**：模型 `dereverb_mel_band_roformer_less_aggressive_anvuew_sdr_18.8050.ckpt`，进度 0.52→0.64；
  6. **Seed-VC 转换**：`f0_condition=True`（默认）走 `cover_studio_seed_fast_worker.py`，否则走 `cover_studio_seed_worker.py`（内部 `import app` 复用 `app.voice_conversion` 流式生成器，22.05 kHz 模型）；进度 0.64→0.91；
  7. **混音 `_mix_song`**：采样率不一致先重采样，单/双声道补齐，长度截齐/补零，按 dB 增益相加，峰值超过 0.999 整体缩放；
  8. **响度与导出**：`ffmpeg -af loudnorm=I=-14:LRA=11:TP=-1` → `final/cover.wav`（PCM24）；再 `libmp3lame -b:a 320k` → `final/cover.mp3`；
  9. **返回结果**：成品 MP3、转换后干声、可下载文件列表（成品 wav/mp3、转换人声、人声、伴奏、可选合唱干声）以及包含耗时和参数的处理报告。

**专用歌声推理进程 `cover_studio_seed_fast_worker.py`**（相比原版 `app.py` 的定制点）

- 只加载 44.1 kHz 歌声模型：`DiT_seed_v2_uvit_whisper_base_f0_44k_bigvgan_pruned_ft_ema.pth` + 对应 YAML，以及 CAMPPlus、Whisper、RMVPE、BigVGAN 44k；不加载 22.05 kHz 模型、不加载无用 codec，省显存和启动时间；
- 参考音频截到 `--max-reference-seconds`（默认 12 秒，限制 5~25 秒）；
- 源音频超过 30 秒时按 30 秒首块 + 后续 25 秒步进（5 秒重叠）分块提取 Whisper 内容特征；
- F0：RMVPE 分别提源/参考基频，`--auto-f0` 时按有声段对数中位数差整体平移，`--pitch-shift` 按 `2^(n/12)` 做半音移调；
- 生成阶段按「参考上下文 + 源内容」拼接送入 `model.cfm.inference`，以 30 秒上下文、16 帧重叠循环分块，每块用 BigVGAN 解码后以 `cos²` 交叉淡入淡出拼接；
- 以 PCM24 写出 `converted_vocal.wav`，日志写入 `logs/seed_vc.log`。

**运行目录结构（`cover_studio_outputs/<时间>_<歌名>/`）**

```text
input/song.wav                    统一后的整曲
reference/reference.wav           统一后的参考音频
stems/song_Vocals.wav             分离人声
stems/song_Vocals_peak_safe.wav   峰值保护后的人声
stems/instruments/..._instrumental.wav  伴奏
backing_input / backing/          可选：去合唱输入与主唱/伴唱输出
dereverb_input / dereverb/        可选：去混响输入与输出
converted/converted_vocal.wav     Seed-VC 转换后的干声
final/raw_mix.wav                 混音原始结果
final/cover.wav                   响度标准化后的无损成品
final/cover.mp3                   320 kbps 成品
logs/separation.log / seed_vc.log / backing_vocals.log / dereverb.log
```

### 3.4 实际运行证据

- 目录中保留了作者 2026-11-04 的多轮跑通产物，例如 `20261104_150239_One_Direction_-_What_Makes_You_Beautiful`（含 `final/cover.wav`、`cover.mp3`、`converted_vocal.wav`、`logs/` 等完整 1.7 GB 输出目录）；`test_inputs/short_song.wav` 是短样本测试素材。
- 本次只启动了工作台页面并截图确认 UI 可正常加载，未重新跑 GPU 分离/转换（整首歌在 8 GB 显存上耗时较长、且已有完整输出可佐证流程）。

---

## 4. 复现与运行

```bash
# 1) 一键翻唱工作台（Seed-VC 目录）
cd E:\Application\seed-vc\Seed-VC-V2.0\Seed-VC-V2.0
双击 一键翻唱.bat           # 默认 http://127.0.0.1:7861
# 或手动（离线模式）：
set HF_HUB_OFFLINE=1 & set HF_HUB_DISABLE_XET=1
walkingwithai\python.exe cover_studio.py --port 7861

# 2) MSST GUI（干声提取）
cd E:\Application\DDSP\MSST-GUI-1.3.0\MSST-GUI-1.3.0
双击 msst_gui.exe           # 或 python inference_menu.py

# 3) MSST 命令行（cover_studio 内部实际调用的形式）
env\python.exe inference_modified.py ^
  --model_type bs_roformer ^
  --config_path configs\model_bs_roformer_ep_368_sdr_12.9628.yaml ^
  --start_check_point pretrain\model_bs_roformer_ep_368_sdr_12.9628.ckpt ^
  --input_folder input --store_dir separation_results --extract_instrumental

# 4) Seed-VC 命令行单任务
python inference.py --source source.wav --target reference.wav --output out ^
  --diffusion-steps 50 --f0-condition True --inference-cfg-rate 0.7
```

---

## 5. 已知问题与限制（写文案别踩坑）

1. **Seed-VC 不是训练代码仓库**：README 的 TODO 中「自定义数据训练代码」未完成，实际使用的是零样本推理；如果确实需要「训练」，只有 MSST 仓库提供了 `train.py` / `train_accelerate.py` / `valid.py`，且本套翻唱流程没有用到。
2. **显存与并发**：工作台和原版 Seed-VC 页面同时打开可能争用 8 GB 显存；代码里用 `JOB_LOCK` + Gradio 单并发避免同一工作台重入，但没有跨进程锁。
3. **速度**：一次完整任务包含分离（+TTA 三倍耗时）、可选去合唱/去混响、Seed-VC 扩散与 BigVGAN，整首歌耗时以分钟计；UI 默认参数适合预览，最终质量可用 40~50 步 + 标准分离。
4. **`cover_studio.py` 中分离模型选项与 MSST 预设不一致**：工作台只暴露 BS-RoFormer 1296 与 Mel-Band Kim 两个分离模型；去合唱固定用 aufr33_viperx，去混响固定用 less_aggressive_anvuew，不是 MSST GUI 里可自由组合的全部模型。
5. **峰值保护会改电平**：`_limit_peak` 只在峰值超过 -1 dBFS 时缩放，不改变动态；分离模型 `inference_modified.py` 输出默认是 FLOAT WAV，写盘前需注意客户端兼容性（工作台会在进入 Seed-VC 前转 PCM24）。
6. **授权**：翻唱涉及原曲伴奏与参考声线，页面底部和项目 `责任声明.txt` 都提示「仅使用拥有权利或已获授权的声音与音乐素材」，网站上放音频样例前请确认授权。
7. **个人路径耦合**：`cover_studio.py` 默认写死 MSST 路径 `E:\Application\DDSP\MSST-GUI-1.3.0\MSST-GUI-1.3.0`，通过 `MSST_ROOT` 环境变量才能换目录；换机器需同步改路径。
8. **MSST GUI 无实机截图可用**：原仓库 `images/` 目录为空（README 里的 demo 图缺失），如需 MSST 单独界面图，只能现场启动 `msst_gui.exe` 另截。
