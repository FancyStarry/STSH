#!/bin/bash

# SillyTavern 仓库URL和本地目录
SIL_TAVERN_DIR="$HOME/SillyTavern"

echo "==================================="
echo "SillyTavern 启动/更新脚本"
echo "==================================="

# 假设 pkg 命令存在并执行包更新和安装
echo "正在更新包列表并安装 git 和 nodejs-lts..."
echo "==================================="
pkg update && pkg install git nodejs-lts -y

# 检查前一个命令的退出状态。如果安装失败，脚本将停止。
if [ $? -ne 0 ]; then
    echo "错误：pkg 更新或安装 git/nodejs-lts 失败。请检查网络连接或手动运行上述命令。"
    exit 1
fi
echo "==================================="
echo "基础依赖安装尝试完成。"
echo "==================================="

# 克隆仓库
if [ ! -d "$SIL_TAVERN_DIR" ]; then
    echo "未检测到 SillyTavern 仓库，正在克隆到 '$SIL_TAVERN_DIR'..."
    git clone "https://github.com/SillyTavern/SillyTavern" "$SIL_TAVERN_DIR"
    if [ $? -ne 0 ]; then
        echo "错误：无法克隆 SillyTavern 仓库。请检查网络连接和权限。"
        exit 1
    fi
else
    echo "SillyTavern 仓库 '$SIL_TAVERN_DIR' 已存在。"
fi

# 进入 SillyTavern 目录
echo "==================================="
echo "正在进入 SillyTavern 目录: '$SIL_TAVERN_DIR'..."
cd "$SIL_TAVERN_DIR" || { echo "错误：无法进入 SillyTavern 目录 '$SIL_TAVERN_DIR'。" ; exit 1; }

# 更新 SillyTavern
echo "==================================="
echo "正在更新 SillyTavern..."
echo "==================================="
git pull --rebase --autostash
if [ $? -ne 0 ]; then
    echo "警告：Git 更新可能遇到问题。请检查输出。"
fi

# 检查并安装 npm 依赖
echo "==================================="
echo "正在检查并安装 npm 依赖..."
echo "==================================="
npm install --no-audit --no-fund --loglevel=error
if [ $? -ne 0 ]; then
    echo "错误：npm 依赖安装失败。请检查网络连接或手动运行 'npm install'。"
    exit 1
fi
echo "==================================="
echo "npm 依赖安装完成。"
# 启动 SillyTavern
echo "==================================="
echo "正在启动 SillyTavern..."
echo "在浏览器打开http://127.0.0.1:8000来访问"
echo "如需停止，请按 Ctrl+C。"
echo "==================================="
node server.js