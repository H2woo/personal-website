# 项目 04 · 深度学习实验（CIFAR-10 图像分类 + MuJoCo 视觉强化学习）

> 本目录保存项目 04 的运行结果图片与实现流程说明，供个人网站「精选项目」页的内容编写、配图和后续维护使用。
> 素材来源：`D:\Applications\DL\deeplearning-main\deeplearning-main`（PyTorch 实验脚本合集，无 Web 界面）
> 记录时间：2026-12-16

---

## 1. 图片清单

| 文件 | 说明 | 尺寸 |
| --- | --- | --- |
| `train_curve.png` / `.webp` | 备选 · 教学合辑脚本 `second.py` 产出的曲线（任务 1~3 连续演示版） | 1200 × 500 |
| `train_curve_task2.png` / `.webp` | 主图 · task2（BN + Dropout + 数据增强）3 个 epoch 的 Train/Test Loss 与 Accuracy 曲线 | 1200 × 500 |
| `train_curve_task3.png` / `.webp` | 主图 · task3 在 task2 基础上加入余弦退火学习率调度（CosineAnnealingLR）后的曲线 | 1200 × 500 |
| `train_curve_task4.png` / `.webp` | 主图 · task4 加余弦退火 + 早停（patience=3，最多 10 epoch）实际训练 9 轮后的曲线，测试集准确率约 72% | 1200 × 500 |

说明：

- 4 张曲线图均来自原项目目录中作者运行生成的 `train_curve*.png`，本目录只做原样归档和 WebP 转换。
- 本次另外实际跑了 `task2.py`（RTX 4060，约 30 秒跑完 3 个 epoch），输出为 `TestAcc 57.47% → 62.32% → 64.92%`，与 `train_curve_task2.png` 曲线一致；其余 task 本次未逐个重跑，以下流程与结论均依据源码和已有曲线整理。
- 没有界面截图：该项目是纯脚本实验（PyTorch / MuJoCo），没有前端或服务端页面，可供网站使用的是训练曲线与模型/算法流程本身。

---

## 2. 项目事实（可用于网站文案）

- **定位**：一个从零实现、注释详尽（几乎逐行中文注释）的深度学习入门到进阶实验集，分两条主线：
  1. **CIFAR-10 图像分类**：手写 `SimpleCNN`，从基础版 → 加 BN/Dropout 与数据增强 → 画训练曲线 → 加余弦退火学习率 → 加早停与最优权重保存，逐步迭代并对比效果；训练完成后写交互式单图推理脚本。
  2. **MuJoCo 视觉强化学习**：把 MuJoCo 物理引擎渲染的 128×128 画面送入自写 CNN `VisionEncoder` 编成 128 维视觉特征，再用 PPO（Actor-Critic + GAE + Clip）训练 Ant / HalfCheetah 连续控制策略，并用 `mujoco.viewer` 实时可视化。
- **技术栈**：Python、PyTorch、torchvision、matplotlib、MuJoCo（`mujoco` + `mujoco.viewer`）、NumPy、Pillow。
- **数据集**：CIFAR-10 官方 Python 批次（`data/cifar-10-batches-py`，5 万训练 + 1 万测试，共 178 MB），代码里 `download=True` 自动校验/下载。
- **模型规模**：`SimpleCNN` 约 110 万参数（4.29 MB 权重文件）；`VisionEncoder` 约 420 万参数（`32768×128` 的全连接占绝大部分）。
- **公开链接**：暂未找到仓库地址（本地目录名为 `deeplearning-main`，无 `.git`、无 README）。

---

## 3. 实现流程

### 3.1 脚本关系总览

```text
CIFAR-10 监督学习线                         MuJoCo 视觉强化学习线
──────────────────────────────             ──────────────────────────────
test.py           基础 CNN，10 epoch，保存 cifar10_cnn_trained.pth
   │
task1.py          加 BN + Dropout + 数据增强，3 epoch 打印指标
   │
task2.py          加指标记录 + matplotlib 双图，保存 train_curve_task2.png
   │
task3.py          加 CosineAnnealingLR 余弦退火，保存 train_curve_task3.png
   │
task4.py          加早停 patience=3 + 最优权重保存 best_model_task4.pth
   │
classify.py       加载 cifar10_cnn_trained.pth，交互式单图预测（中文字段名）
debug_classify.py / diagnose.py   GPU 首次推理耗时排查小工具

second.py         把 task1~3 按“任务1/任务2/任务3”合并成一份教学合辑（非独立实验）

1.py              MuJoCo 冒烟测试（内联 XML 小球）
ant.xml           MuJoCo Ant 四足模型（8 个电机，带 track 相机）
bot.xml           实际内容是 HalfCheetah 模型（6 个电机）
task5.py          VisionEncoder + MuJoCo 离屏渲染，100 步打印视觉特征
task6.py          视觉 PPO 训练 Ant（冻结 CNN，只训 Actor-Critic，3 个 episode）
task7.py          视觉 PPO 训练 HalfCheetah（2000 episode、周期存 checkpoint）
```

> 注：`1.py` 是 MuJoCo 安装验证；`ielts.txt` 为空文件；`客户参观接待准备.txt` 是无关的个人工作笔记，未归档、也不用于项目文案。

### 3.2 CIFAR-10 分类：模型结构

**基础版 `SimpleCNN`**（`test.py`、`classify.py`，无 BN/Dropout）：

```text
输入 [B, 3, 32, 32]
 ├─ Conv2d(3→32, k=3, p=1) → ReLU → MaxPool2d(2)      → [B, 32, 16, 16]
 ├─ Conv2d(32→64, k=3, p=1) → ReLU → MaxPool2d(2)     → [B, 64, 8, 8]
 ├─ Flatten                                           → [B, 4096]
 ├─ Linear(4096→256) → ReLU
 └─ Linear(256→10)                                    → 10 类得分
```

**改进版 `SimpleCNN`**（`task1.py` ~ `task4.py`、`second.py`）：在每层卷积后插入 `BatchNorm2d`，并在全连接 `256→10` 之前加 `Dropout(0.3)`。输出尺寸不变，参数量约 110 万。

### 3.3 CIFAR-10 分类：训练流程

1. **数据预处理**
   - 训练集：`RandomCrop(32, padding=4)` + `RandomHorizontalFlip()` + `ToTensor()` + `Normalize(0.5, 0.5)`（像素映射到 `[-1, 1]`）；
   - 测试集：只做 `ToTensor()` + `Normalize`，不加入随机变换，保证评估稳定。
2. **数据加载**：`DataLoader(batch_size=64, shuffle=True)` 训练、`shuffle=False` 测试。
3. **单 epoch 训练 `train_one_epoch`**：`model.train()` → 逐 batch `zero_grad → forward → CrossEntropyLoss → backward → Adam.step()`，累计平均 loss 与准确率。
4. **单 epoch 评估 `test_one_epoch`**：`model.eval()` + `torch.no_grad()`，只统计 loss 与准确率，不更新权重。
5. **优化配置**：`CrossEntropyLoss` + `Adam(lr=1e-3)`；`device = cuda if available else cpu`。

**四个任务的递进差异**

| 脚本 | 相对上一版新增 | 训练轮数 | 产出文件 |
| --- | --- | --- | --- |
| `test.py` | 干净基线：基础 CNN，无 BN / Dropout / 增强，训练完保存权重 | 10 | `cifar10_cnn_trained.pth` |
| `task1.py` | BN + Dropout(0.3) + 训练集随机裁剪/翻转增强 | 3 | 无（仅打印） |
| `task2.py` | 记录每轮 loss/acc 列表，用 matplotlib 画 1×2 子图（Loss / Accuracy） | 3 | `train_curve_task2.png` |
| `task3.py` | 加 `CosineAnnealingLR(optimizer, T_max=3)`，每轮 `scheduler.step()` 并打印当前学习率 | 3 | `train_curve_task3.png` |
| `task4.py` | `max_epoch=10`；以测试集准确率做早停（`patience=3`），每次刷新最优就 `torch.save(model.state_dict(), "best_model_task4.pth")` | ≤10（实际 9） | `best_model_task4.pth`、`train_curve_task4.png` |

**训练循环核心（task4 早停逻辑）**

```python
for epoch in range(max_epoch):
    tr_loss, tr_acc = train_one_epoch(model, train_loader, criterion, optimizer)
    te_loss, te_acc = test_one_epoch(model, test_loader, criterion)
    scheduler.step()
    if te_acc > best_acc:
        best_acc = te_acc; wait_count = 0
        torch.save(model.state_dict(), "best_model_task4.pth")
    else:
        wait_count += 1
        if wait_count >= patience:      # patience = 3
            break
```

**结果观察（来自已有曲线）**

- 3 个 epoch 的 BN+Dropout+增强版本，测试集准确率从约 57% 升到约 65%（task2/task3）；由于训练阶段启用了 Dropout 和随机增强、测试阶段关闭，曲线中会出现「测试准确率高于训练准确率」的现象，属于正常口径差异。
- task4 实际训练 9 轮后早停，测试集准确率最高约 72%，训练集准确率约 66%。
- 余弦退火在 3 个 epoch 的短训练里对最终精度影响有限（`T_max` 与总 epoch 相同，学习率按余弦从 1e-3 退到 0）。

### 3.4 单图推理 `classify.py`

- 重新定义**不带 BN 的** `SimpleCNN`（与 `test.py` 保存的 `cifar10_cnn_trained.pth` 结构一致），加载权重后 `model.eval()`；
- 预处理：`Resize((32, 32))` → `ToTensor()` → `Normalize(0.5, 0.5)`；
- 类别表（中文）：飞机、汽车、鸟、猫、鹿、狗、青蛙、马、船、卡车；
- 先用一个随机张量预热 GPU（避免首次 CUDA 内核编译被误认为模型慢），随后循环读取用户拖入的图片路径，输出预测类别与单张耗时；输入 `q` 退出。
- 本次实测（RTX 4060）：`test.png`（猫表情包）→ **猫**，0.08 s；`test2.png`（卡通人物）→ 狗；`1.jpg`、`2.jpg`（卡通角色）→ 狗。后三张不属于 CIFAR-10 分布，结果仅用于验证推理链路能跑通，不代表模型泛化能力。

### 3.5 视觉编码器与 MuJoCo 环境（`task5.py`）

**`VisionEncoder` 结构**

```text
输入 [B, 3, 128, 128]
 ├─ Conv2d(3→32, k3, s2, p1) → BN → ReLU     → [B, 32, 64, 64]
 ├─ Conv2d(32→64, k3, s2, p1) → BN → ReLU    → [B, 64, 32, 32]
 ├─ Conv2d(64→128, k3, s2, p1) → BN → ReLU   → [B, 128, 16, 16]
 ├─ Flatten                                  → [B, 32768]
 └─ Linear(32768 → 128)                      → [B, 128] 视觉特征向量
```

**`task5.py` 流程**

1. `mujoco.MjModel.from_xml_path("ant.xml")` 加载四足机器人，`MjData` 保存状态；
2. `mujoco.Renderer(model, height=128, width=128)` 创建 128×128 离屏渲染器，默认创建相机；
3. 循环 100 步：`mj_step` 推进一步物理仿真 → `renderer.update_scene(data, camera="track")` 跟随躯干相机 → `renderer.render()` 得到 `uint8 RGB` 图像 → 转 float / 255 并 `permute(2,0,1)` 成 `[1,3,128,128]` → 送入 `VisionEncoder` → 打印 128 维特征的前 5 个值；
4. 这条链路是 task6/task7 中「用图像当观测」的感知基础：策略网络不直接读关节状态，只看渲染出来的画面特征。

### 3.6 视觉 PPO 强化学习（`task6.py` / `task7.py`）

```text
MuJoCo 环境 (ant.xml / half_cheetah.xml)
   │ mj_step → renderer.update_scene(camera="track") → 128×128 RGB
   ▼
VisionEncoder（task6 中 requires_grad_(False) 冻结）→ 128 维 obs
   ▼
ActorCritic (MLP 128→256→256)
   ├─ Actor：输出高斯分布均值 mean[act_dim] + 可学习 log_std[act_dim]，采样 action
   └─ Critic：输出状态价值 V(s) [1]
   ▼
action 写入 data.ctrl[:] → 下一步仿真
   │ 收集 (obs, act, log_prob, value, reward, done) 到 PPOBuffer
   ▼
每 ROLLOUT_STEPS=1000 步：GAE 计算优势 → PPO 更新 PPO_EPOCHS=10 轮
```

**网络与超参数**

| 项 | 取值 |
| --- | --- |
| 观测 | 128 维视觉特征向量（来自 `VisionEncoder`） |
| 动作 | 连续高斯动作，`task6` 为 8 维（Ant 的 4 条腿 × 2 关节），`task7` 默认 8 维 |
| Actor / Critic 隐层 | 256 → 256，ReLU，两个独立 MLP 主干 |
| 可学习噪声 | `actor_logstd = nn.Parameter(zeros(act_dim))`，`std = exp(logstd)` |
| 优化器 | Adam，`lr=3e-4`；`task6` 中把冻结的 CNN 参数也传入了，但 `requires_grad=False` 不会更新 |
| PPO | `CLIP_EPS=0.2`、`PPO_EPOCHS=10`、`VAL_COEFF=0.5`、`ENT_COEFF=0.01` |
| GAE | `gamma=0.99`、`lambda=0.95`，`delta = r + γ·V(s')·(1-done) − V(s)` |
| Rollout / Episode | 每 1000 步更新一次；每个 episode 最多 500 步；`task6` 只跑 3 个 episode，`task7` 最多 2000 个 |

**PPO 损失（`task6.py`/`task7.py`）**

```python
ratio = exp(new_logp - old_logp)
surr1 = ratio * advantage
surr2 = clamp(ratio, 1 - 0.2, 1 + 0.2) * advantage
policy_loss = -min(surr1, surr2).mean()
value_loss  = MSELoss(new_value, return_)
loss = policy_loss + 0.5 * value_loss - 0.01 * entropy.mean()
```

**奖励与终止（Ant 版，`compute_reward` / `is_done`）**

```python
reward = qvel[0]                               # 躯干前进速度
       + 0.05 * (1.0 if qpos[2] > 0.35 else -2.0)   # 躯干高度约束
       - 0.005 * sum(ctrl ** 2)                # 控制能耗惩罚
done = 1.0 if qpos[2] < 0.25 else 0.0          # 躯干过低判定失败
```

**两个 PPO 脚本的差异**

- `task6.py`：环境 `ant.xml`，8 维动作与 8 个电机匹配；`vision_encoder.requires_grad_(False)` 冻结 CNN，只训练 Actor-Critic；`mujoco.viewer.launch_passive` 打开窗口实时看，`while viewer.is_running() and episode < 3`，每 1000 步做一次 PPO 更新并清空 buffer 后 `break` 进下一 episode。
- `task7.py`：面向 HalfCheetah，按 2000 episode 运行；因为 GLFW 多窗口问题把 `launch_passive` 放进每个 episode 的 `with` 块里；每 30 个 episode 保存 checkpoint 到 `./ant_vision_ckpt/ckpt_ep{episode}.pth`（含 `vision_encoder`、`ac`、`optimizer`、`episode`），并记录最近 20 个 episode 的平均回报/步数。

### 3.7 辅助脚本

- `debug_classify.py` / `diagnose.py`：分阶段打印 import、模型搬 GPU、加载权重、预处理、推理的耗时；`diagnose.py` 对比首次/第二次推理，用来确认「首次 30~60 秒」是 CUDA 内核编译而不是模型本身慢；两者都硬编码 `device="cuda"`，只能在有 NVIDIA GPU 的环境运行。
- `1.py`：用内联 XML 创建单个球体的 MuJoCo 模型并 `mj_step` 一步，验证 `mujoco` 安装成功。
- `second.py`：把 task1 + task2 绘图 + task3 余弦退火拼成一份「任务 1 / 任务 2 / 任务 3」教学合辑，注释最完整，`train_curve.png` 即由此脚本产出。

---

## 4. 复现与运行

依赖：`torch`、`torchvision`、`matplotlib`、`mujoco`、`numpy`、`pillow`。仓库没有 `requirements.txt`。

```bash
# 以本机已验证可用的环境为例（PyTorch 2.5.1+cu121，Python 3.10）
cd D:/Applications/DL/deeplearning-main/deeplearning-main

# CIFAR-10 训练（数据集已在 ./data，无需重新下载）
python task2.py      # 画曲线
python task3.py      # 余弦退火
python task4.py      # 早停 + 保存 best_model_task4.pth

# 单图推理
python classify.py   # 按提示拖入图片路径，输入 q 退出

# MuJoCo 相关
python 1.py          # 冒烟测试
python task5.py      # VisionEncoder 特征提取 100 步
python task6.py      # 视觉 PPO 训练 Ant（会弹出 viewer 窗口）
python task7.py      # 视觉 PPO 训练 HalfCheetah（见下方已知问题）
```

---

## 5. 本次核实情况

- **已实际运行**：
  - `task2.py` 在 RTX 4060（PyTorch 2.5.1+cu121）下完整跑完 3 个 epoch：`57.47% → 62.32% → 64.92%`，并重新生成曲线；
  - `classify.py` 加载 `cifar10_cnn_trained.pth` 对 `test.png / test2.png / 1.jpg / 2.jpg` 完成推理；
  - 检查了全部 13 个 `.py` 源码、`ant.xml`、`bot.xml` 与 `data/` 内容。
- **未重跑**（按需求只读代码总结）：`task1.py`、`task3.py`、`task4.py`、`task5.py`、`task6.py`、`task7.py`、`test.py`、`second.py`；相关流程与结果来自源码和仓库自带曲线/权重文件。

---

## 6. 已知问题与限制（写文案时不要夸大）

1. **`task7.py` 找不到模型文件**：脚本 `from_xml_path("half_cheetah.xml")`，但目录里没有 `half_cheetah.xml`；`bot.xml` 的内容实际是 HalfCheetah MJCF（6 个电机），疑似文件名不一致，需要复制/改名为 `half_cheetah.xml` 才能跑。
2. **`task7.py` 动作维度不匹配**：`ActorCritic` 默认/实例化 `act_dim=8`，而 HalfCheetah（`bot.xml`）只有 6 个电机，执行 `data.ctrl[:] = action[0]` 会因长度不一致报错；改 `act_dim=6` 才匹配（`task7.py` 里 `ActorCritic` 默认值是 6，但主程序传了 8）。
3. **`task6.py` 不算完整训练**：只设了 3 个 episode、每 episode 最多 500 步，总共约 1500 步，刚够触发一次 1000 步 rollout 的 PPO 更新；`VisionEncoder` 默认冻结（注释中说明想端到端就把 `requires_grad_(False)` 注释掉）；`compute_reward/is_done` 每一步先 `mj_step` 再读状态、动作下一步才生效，属于简化写法，不是严格的标准环境接口。
4. **推理脚本与最优权重不配套**：`classify.py` 里是没有 BN/Dropout 的基础 `SimpleCNN`，对应 `test.py` 的 `cifar10_cnn_trained.pth`；若换成 `best_model_task4.pth`（带 BN 结构）会 `load_state_dict` 键不匹配，需要给 `classify.py` 换上带 BN 的网络定义。
5. **测试图片为表情包/卡通图**：`test.png`、`test2.png`、`1.jpg`、`2.jpg` 不属于 CIFAR-10 分布，推理结果只能说明链路跑通，不能用来展示模型精度；模型的真实指标以 CIFAR-10 测试集曲线为准（task4 约 72%）。
6. **依赖无声明**：没有 `requirements.txt`、没有 README，`task6/task7` 的 `mujoco.viewer` 需要本机显示环境/OpenGL；`debug_classify.py`、`diagnose.py` 硬编码 CUDA。
7. **未隔离的实验记录**：`second.py` 是 task1~3 的合辑，和独立 task 脚本重复；`.gitignore` 只忽略了 CIFAR-10 压缩包和虚拟环境。

---

## 7. 文件对照表（源项目 → 用途）

| 文件 | 作用 |
| --- | --- |
| `test.py` | 基础 CNN 训练脚本（10 epoch，保存 `cifar10_cnn_trained.pth`） |
| `task1.py` | SimpleCNN + BN + Dropout + 数据增强，3 epoch |
| `task2.py` | task1 + 指标可视化，产出 `train_curve_task2.png` |
| `task3.py` | task2 + CosineAnnealingLR，产出 `train_curve_task3.png` |
| `task4.py` | task3 + 早停（patience=3）+ 最优权重，产出 `best_model_task4.pth`、`train_curve_task4.png` |
| `second.py` | task1~3 教学合辑，产出 `train_curve.png` |
| `classify.py` | 单图推理交互脚本（中文类别、GPU 预热、耗时统计） |
| `debug_classify.py` / `diagnose.py` | 推理各阶段 / 首次 CUDA 耗时诊断 |
| `task5.py` | VisionEncoder + `ant.xml` 离屏渲染 100 步特征提取 |
| `task6.py` | 视觉 PPO 训练 Ant（冻结 CNN，3 episode，viewer 可视化） |
| `task7.py` | 视觉 PPO 训练 HalfCheetah（2000 episode、周期 checkpoint） |
| `1.py` | MuJoCo 内联 XML 冒烟测试 |
| `ant.xml` / `bot.xml` | MuJoCo Ant（8 电机）/ HalfCheetah（6 电机）模型 |
| `data/cifar-10-batches-py/` | CIFAR-10 数据集（178 MB） |
| `cifar10_cnn_trained.pth` | 基础 CNN 权重（约 4.3 MB） |
| `best_model_task4.pth` | task4 最优权重（约 4.3 MB，带 BN） |
| `train_curve*.png` | 4 张训练曲线（已归档到本目录） |
| `test.png` / `test2.png` / `1.jpg` / `2.jpg` | 推理演示用图片 |

---

## 8. 核心代码片段（项目页展示用）

以下代码直接摘自源项目，只做了注释精简，可原样作为项目页的代码卡片使用。

### 8.1 三层卷积视觉编码器 `VisionEncoder`（`task5.py` / `task6.py`）

把 128×128 的 MuJoCo 渲染画面压成 128 维视觉特征：3 层 `stride=2` 的卷积（3→32→64→128）逐层把空间尺寸减半，最后接一层线性投影。这是「用图像当观测」的感知入口。

```python
class VisionEncoder(nn.Module):
    def __init__(self, embed_dim=128):
        super().__init__()
        self.cnn = nn.Sequential(
            nn.Conv2d(3, 32, kernel_size=3, stride=2, padding=1),   # [B, 3, 128, 128] -> [B, 32, 64, 64]
            nn.BatchNorm2d(32),
            nn.ReLU(),
            nn.Conv2d(32, 64, kernel_size=3, stride=2, padding=1),  # -> [B, 64, 32, 32]
            nn.BatchNorm2d(64),
            nn.ReLU(),
            nn.Conv2d(64, 128, kernel_size=3, stride=2, padding=1), # -> [B, 128, 16, 16]
            nn.BatchNorm2d(128),
            nn.ReLU(),
        )
        # 128×128 输入经过 3 次 stride=2 → 16×16，展平为 128*16*16 = 32768
        self.proj = nn.Linear(128 * 16 * 16, embed_dim)

    def forward(self, x):
        feat_map = self.cnn(x)
        b, c, h, w = feat_map.shape
        flat = feat_map.reshape(b, c * h * w)
        return self.proj(flat)      # [B, 128]
```

> 形状链路：`[B,3,128,128] → [B,32,64,64] → [B,64,32,32] → [B,128,16,16] → [B,32768] → [B,128]`。

### 8.2 带 BN + Dropout 的 `SimpleCNN`（`task2.py`，CIFAR-10 分类）

两层 3×3 卷积 + BN + MaxPool，再展平接全连接分类头；`Dropout(0.3)` 只在训练时生效。

```python
class SimpleCNN(nn.Module):
    def __init__(self):
        super().__init__()
        self.conv_layers = nn.Sequential(
            nn.Conv2d(3, 32, kernel_size=3, padding=1),
            nn.BatchNorm2d(32),
            nn.ReLU(),
            nn.MaxPool2d(2),                     # [B, 32, 16, 16]
            nn.Conv2d(32, 64, kernel_size=3, padding=1),
            nn.BatchNorm2d(64),
            nn.ReLU(),
            nn.MaxPool2d(2),                     # [B, 64, 8, 8]
        )
        self.fc_layers = nn.Sequential(
            nn.Linear(64 * 8 * 8, 256),
            nn.ReLU(),
            nn.Dropout(0.3),
            nn.Linear(256, 10),
        )

    def forward(self, x):
        feat = self.conv_layers(x)
        feat = feat.view(feat.size(0), -1)       # 展平 [B, 4096]
        return self.fc_layers(feat)
```

### 8.3 训练与评估一个 epoch（`task2.py`）

```python
def train_one_epoch(model, loader, criterion, optimizer):
    model.train()
    total_loss, correct, total = 0.0, 0, 0
    for imgs, labels in loader:
        imgs, labels = imgs.to(device), labels.to(device)
        optimizer.zero_grad()
        out = model(imgs)
        loss = criterion(out, labels)
        loss.backward()
        optimizer.step()
        total_loss += loss.item()
        _, pred = torch.max(out, 1)
        total += labels.size(0)
        correct += (pred == labels).sum().item()
    return total_loss / len(loader), correct / total


def test_one_epoch(model, loader, criterion):
    model.eval()
    total_loss, correct, total = 0.0, 0, 0
    with torch.no_grad():
        for imgs, labels in loader:
            imgs, labels = imgs.to(device), labels.to(device)
            out = model(imgs)
            loss = criterion(out, labels)
            total_loss += loss.item()
            _, pred = torch.max(out, 1)
            total += labels.size(0)
            correct += (pred == labels).sum().item()
    return total_loss / len(loader), correct / total
```

### 8.4 手写 PPO 更新（`task6.py`）

每收集满 `ROLLOUT_STEPS=1000` 步做一次更新：GAE 估计优势，裁剪比率 `CLIP_EPS=0.2`，共 `PPO_EPOCHS=10` 轮。

```python
for _ in range(PPO_EPOCHS):
    new_logp, new_val, entropy = ac.evaluate(obs_buf, acts_buf)
    ratio = torch.exp(new_logp - logp_buf)

    surr1 = ratio * adv_buf
    surr2 = torch.clamp(ratio, 1 - CLIP_EPS, 1 + CLIP_EPS) * adv_buf
    policy_loss = -torch.min(surr1, surr2).mean()

    value_loss = nn.MSELoss()(new_val.squeeze(-1), ret_buf)
    loss = policy_loss + VAL_COEFF * value_loss - ENT_COEFF * entropy.mean()

    optimizer.zero_grad()
    loss.backward()
    optimizer.step()
```

### 8.5 展示建议

- 项目页代码卡片优先放 **8.1 三层卷积编码器**（最能代表「视觉输入 → 特征」的学习点），配一张 `train_curve_task4.webp` 曲线；
- 第二块放 **8.2 / 8.3** 说明监督学习部分；
- 第三块放 **8.4** 说明强化学习部分不是调库，而是手写 PPO；
- 文案口径仍按第 6 节：这些是课程式学习实验，`task6` 只跑了 3 个 episode，不要写成「训练出可用策略」或「商业级模型」。
