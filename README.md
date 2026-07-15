# AI Infra Learning Lab

面向 AI Infra / LLM 推理部署与性能优化方向的 24 周学习实验仓库。

当前阶段：**第 1 周——Linux、Git 与可复现环境**。

本仓库不会把未运行的代码或未测量的性能结果描述成已经完成的成果。学习记录、实验配置、原始数据和结论必须能够相互对应。

## 第 1 周目标

- 在 Linux、WSL2 或远程 Ubuntu 中独立创建和维护开发环境。
- 使用脚本创建 Python 虚拟环境并安装锁定版本的依赖。
- 使用统一入口运行实验，保存配置、环境信息、日志和退出码。
- 建立概念、实验、调试和技术决策的记录规范。
- 完成 Git 分支、合并、标签和至少 5 次有意义提交的练习。

## 快速开始

推荐环境：Ubuntu 22.04/24.04、WSL2 或远程 Ubuntu，Python 3.10 及以上。

```bash
git clone https://github.com/congratss/ai-infra-learning-lab.git
cd ai-infra-learning-lab

bash scripts/setup_env.sh
bash scripts/run_experiment.sh configs/example.yaml
```

实验结果会写入 `outputs/<时间戳>/`，其中包括：

- `config.yaml`：本次运行使用的配置副本。
- `command.txt`：完整执行命令。
- `environment.txt`：Python、Git、操作系统和 GPU 环境信息。
- `run.log`：标准输出和标准错误。
- `exit_code.txt`：实验进程退出码。

`outputs/` 默认不提交到 Git。

## 仓库结构

```text
.
├── configs/                 # 可版本化的实验配置
├── notes/
│   ├── concepts/            # 概念笔记
│   ├── experiments/         # 实验问题、假设、结果与结论
│   ├── debugging/           # 错误定位记录
│   └── decisions/           # 技术选择及其理由
├── scripts/
│   ├── setup_env.sh         # 创建可复现 Python 环境
│   └── run_experiment.sh    # 运行实验并保存证据
├── src/                     # 最小可运行实验代码
├── environment.md           # 环境创建和排查说明
├── skills_matrix.md         # 技能基线与证据
└── requirements.lock.txt    # 锁定的 Python 依赖
```

## 24 周 Milestone

| 阶段 | 周数 | 目标 | 主要产物 |
|---|---:|---|---|
| 工程地基 | 1～2 | Linux、Git、Python 工程化、C++/CMake | 环境脚本与调试记录 |
| Transformer 与 PyTorch | 3～6 | Decoder、训练循环、显存账本 | `transformer-shape-memory-lab` |
| 推理服务入门 | 7～9 | LLM 服务与基线 Benchmark | `llm-serving-baseline` |
| CUDA 与算子优化 | 10～14 | CUDA/Triton Kernel 与 Profiling | `gpu-kernel-bench` |
| 分布式训练 | 15～18 | DDP、AMP、FSDP2 与通信 | `distributed-training-memory-lab` |
| 推理优化与求职项目 | 19～24 | 量化、缓存、工程化与性能回归 | `llm-serving-perf-lab` |

## 第 1 周验收清单

- [ ] 从新目录按 README 重新创建环境。
- [ ] 删除 `.venv` 后可以再次运行 `setup_env.sh` 恢复环境。
- [ ] 能使用 SSH 和 tmux 管理远程会话。
- [ ] 完成至少 5 次有意义的 Git 提交。
- [ ] 完成一次分支创建、合并和标签练习。
- [ ] 亲自完成并记录一次依赖冲突定位实验。
- [ ] 能解释如何从环境变量、可执行文件路径和版本入手排查依赖错误。

## 实验原则

1. 先跑通，再理解，再优化。
2. 性能结论必须保留硬件、软件版本、配置和原始数据。
3. 不提交 API Key、SSH Key、Token、模型权重和无法解释的代码。
4. 没有 Baseline 和重复测量，不写性能提升百分比。

## 当前状态

仓库骨架、环境脚本和最小实验已建立。`setup_env.sh` 已在 Ubuntu 24.04 / WSL2 中通过“首次创建 → 运行实验 → 删除 `.venv` → 重建 → 再次运行”验证，两次确定性输出一致。依赖冲突实验、SSH/tmux 操作和其余学习验收项需要学习者亲自执行并补充证据。
