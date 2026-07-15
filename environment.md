# 可复现环境说明

## 推荐环境

- Windows 11 + WSL2 Ubuntu，或远程 Ubuntu。
- Python 3.10 及以上。
- Git 2.x。
- 可选：NVIDIA GPU、驱动和 `nvidia-smi`。

## 首次创建

```bash
git clone https://github.com/congratss/ai-infra-learning-lab.git
cd ai-infra-learning-lab
bash scripts/setup_env.sh
```

验证解释器和依赖来源：

```bash
source .venv/bin/activate
which python
python --version
python -m pip --version
python -m pip check
deactivate
```

## 删除后重建

删除 `.venv` 前，先确认当前目录确实是本仓库：

```bash
pwd
git status
rm -rf .venv
bash scripts/setup_env.sh
```

`requirements.lock.txt` 是当前的安装入口；新增直接依赖时，同时更新并验证锁定文件。

## 环境信息采集

执行并将结果填入实验记录：

```bash
uname -a
cat /etc/os-release
python3 --version
git --version
nvidia-smi
env | sort
```

不要将包含 Token、代理密码或私有地址的完整 `env` 输出提交到 GitHub。

## 依赖问题排查顺序

1. **环境**：当前是否位于预期的 WSL/Ubuntu 和虚拟环境。
2. **路径**：检查 `which python`、`which pip` 和 `$PATH`。
3. **版本**：记录 Python、pip、目标包、驱动和 CUDA 版本。
4. **依赖关系**：使用 `python -m pip check` 和 `python -m pip show <package>`。
5. **最小复现**：在新虚拟环境中只安装触发问题的最小依赖集合。
6. **证据记录**：保存完整命令、报错、假设、验证过程和修复结果。

## 本机环境快照

以下快照来自 2026-07-15 的首次仓库验证；后续硬件或软件升级时需要更新：

| 项目 | 实际值 |
|---|---|
| 操作系统/WSL 版本 | Ubuntu 24.04 / WSL2 |
| Python | 3.12.3 |
| Git | 2.43.0 |
| GPU | NVIDIA GeForce RTX 4060 Laptop GPU，8188 MiB |
| NVIDIA 驱动 | Windows 581.29 / WSL NVIDIA-SMI 580.82.10 |
| CUDA（驱动报告的最高兼容版本） | 13.0 |

首次验证时补装了 Ubuntu 系统包 `python3.12-venv`。这是 `python3 -m venv` 在当前 WSL 发行版中正常工作的前置条件。
