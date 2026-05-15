#!/bin/bash

# ============================================
# Telegram 群发机器人 一键部署脚本
# Ubuntu 22.04 / Debian 12
# 单文件完整版
# ============================================

set -e

clear

echo "==========================================="
echo " Telegram 群发机器人 一键安装"
echo "==========================================="

sleep 1

read -p "请输入 BOT TOKEN: " BOT_TOKEN
read -p "请输入 OWNER ID: " OWNER_ID

PROJECT_DIR="/root/tg_sender_bot"

echo ""
echo "开始安装环境..."
echo ""

apt update -y
apt upgrade -y

apt install -y \
python3 \
python3-pip \
python3-venv \
redis-server \
sqlite3 \
curl \
wget \
git \
screen

mkdir -p ${PROJECT_DIR}
mkdir -p ${PROJECT_DIR}/data
mkdir -p ${PROJECT_DIR}/logs

cd ${PROJECT_DIR}

echo ""
echo "创建虚拟环境..."
echo ""

python3 -m venv venv
source venv/bin/activate

pip install --upgrade pip

cat > requirements.txt <<EOF
aiogram==3.7.0
redis==5.0.4
aiosqlite==0.20.0
loguru==0.7.2
python-dotenv==1.0.1
EOF

pip install -r requirements.txt

echo ""
echo "配置 Redis..."
echo ""

systemctl enable redis-server
systemctl restart redis-server

echo "安装完成"
