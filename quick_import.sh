#!/bin/bash

# Cursor 配置快速导入脚本
# 使用方法: ./quick_import.sh

echo "🚀 Cursor 配置快速导入工具"
echo "================================"

# 检测操作系统
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
    CURSOR_USER_DIR="$HOME/Library/Application Support/Cursor/User"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    OS="Windows"
    CURSOR_USER_DIR="$APPDATA/Cursor/User"
else
    OS="Linux"
    CURSOR_USER_DIR="$HOME/.config/Cursor/User"
fi

echo "✅ 检测到系统: $OS"
echo "📁 Cursor 用户目录: $CURSOR_USER_DIR"

# 检查必要文件
if [ ! -f "settings.json" ]; then
    echo "❌ 错误: 找不到 settings.json 文件"
    exit 1
fi

if [ ! -f "keybindings.json" ]; then
    echo "❌ 错误: 找不到 keybindings.json 文件"
    exit 1
fi

# 备份现有配置
echo "💾 备份现有配置..."
BACKUP_DIR="$HOME/cursor_config_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

if [ -f "$CURSOR_USER_DIR/settings.json" ]; then
    cp "$CURSOR_USER_DIR/settings.json" "$BACKUP_DIR/"
    echo "   - 已备份 settings.json"
fi

if [ -f "$CURSOR_USER_DIR/keybindings.json" ]; then
    cp "$CURSOR_USER_DIR/keybindings.json" "$BACKUP_DIR/"
    echo "   - 已备份 keybindings.json"
fi

if [ -d "$CURSOR_USER_DIR/snippets" ]; then
    cp -r "$CURSOR_USER_DIR/snippets" "$BACKUP_DIR/"
    echo "   - 已备份 snippets 目录"
fi

echo "📦 备份保存到: $BACKUP_DIR"

# 创建目录
echo "📁 创建必要的目录..."
mkdir -p "$CURSOR_USER_DIR"

# 导入配置
echo "📥 导入新配置..."

echo "   - 导入 settings.json..."
cp "settings.json" "$CURSOR_USER_DIR/"

echo "   - 导入 keybindings.json..."
cp "keybindings.json" "$CURSOR_USER_DIR/"

if [ -d "snippets" ]; then
    echo "   - 导入 snippets..."
    cp -r "snippets" "$CURSOR_USER_DIR/"
fi

# 设置权限
echo "🔐 设置文件权限..."
chmod 644 "$CURSOR_USER_DIR/settings.json"
chmod 644 "$CURSOR_USER_DIR/keybindings.json"

echo ""
echo "✅ 配置导入完成！"
echo ""
echo "📋 下一步操作:"
echo "1. 重启 Cursor 以应用新配置"
echo "2. 检查设置是否正确应用"
echo "3. 安装必要的扩展 (参考 extensions_list.txt)"
echo ""
echo "🔄 如需恢复原配置，备份文件保存在: $BACKUP_DIR"
echo ""
echo "�� 享受你的新 Cursor 配置！"
