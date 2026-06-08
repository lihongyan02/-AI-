#!/bin/bash

# ============================================
# 学习日志自动备份脚本
# 用法：./backup.sh
# ============================================

# 设置文件路径
SOURCE_FILE="/Users/lihongyan/Documents/AI学习/学习日志.md"
BACKUP_DIR="/Users/lihongyan/Documents/AI学习/backups"

# 获取今天的日期，格式：2026-06-08
TODAY=$(date +%Y-%m-%d)

# 获取当前时间，格式：18-30-45
TIME=$(date +%H-%M-%S)

# 备份文件名
BACKUP_FILE="${BACKUP_DIR}/学习日志_${TODAY}_${TIME}.md"

# 第一步：检查源文件是否存在
if [ ! -f "$SOURCE_FILE" ]; then
    echo "❌ 错误：找不到文件 $SOURCE_FILE"
    exit 1
fi

# 第二步：如果 backups 文件夹不存在，就创建它
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    echo "📁 已创建备份文件夹：backups/"
fi

# 第三步：复制文件（备份）
cp "$SOURCE_FILE" "$BACKUP_FILE"

# 第四步：显示结果
if [ -f "$BACKUP_FILE" ]; then
    echo "✅ 备份成功！"
    echo "📄 备份文件：$BACKUP_FILE"
    echo "📅 日期时间：$TODAY $TIME"
else
    echo "❌ 备份失败！"
    exit 1
fi
