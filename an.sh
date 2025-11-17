#!/bin/bash

set -e

green() { echo -e "\033[1;32m$1\033[0m"; }
red()   { echo -e "\033[1;31m$1\033[0m"; }

green "🚀 正在准备 Telegram 昵称时钟运行环境..."

install_pkg() {
    if [ -f /etc/debian_version ]; then
        sudo apt update
        sudo apt install -y "$@"
    elif [ -f /etc/redhat-release ]; then
        sudo yum install -y "$@" || sudo dnf install -y "$@"
    else
        red "未知系统，不支持自动安装依赖。请阅读install-manual.txt"
        exit 1
    fi
}

# 检查 Python3
if ! command -v python3 >/dev/null 2>&1; then
    green "未找到 Python3，正在安装..."
    install_pkg python3 python3-pip python3-venv
fi

# 检查 venv 可用性
if ! python3 -m venv --help >/dev/null 2>&1; then
    green "python3-venv 缺失，正在安装..."
    install_pkg python3-venv
fi

# 创建虚拟环境
if [ ! -d "venv" ]; then
    green "创建虚拟环境 venv..."
    python3 -m venv venv
else
    green "虚拟环境已存在，跳过创建。"
fi

# 激活虚拟环境
source venv/bin/activate

# 升级 pip
green "升级 pip..."
pip install --upgrade pip

# 写 requirements.txt（如不存在）
if [ ! -f "requirements.txt" ]; then
    cat > requirements.txt <<EOF
setuptools
emoji
telethon
EOF
    green "已生成 requirements.txt"
fi

# 安装依赖
green "安装依赖..."
pip install -r requirements.txt

green "✨ 完成！虚拟环境已就绪。"
green "你现在可以运行 python3 main.py 或你的脚本啦。"
