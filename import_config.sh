#!/bin/bash

# Cursor 配置导入脚本
# 使用方法: ./import_config.sh

echo "🚀 开始导入 Cursor 配置..."

# 检测操作系统
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    CURSOR_USER_DIR="$HOME/Library/Application Support/Cursor/User"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    # Windows
    CURSOR_USER_DIR="$APPDATA/Cursor/User"
else
    # Linux
    CURSOR_USER_DIR="$HOME/.config/Cursor/User"
fi

echo "检测到系统: $OSTYPE"
echo "Cursor 用户目录: $CURSOR_USER_DIR"

# 创建目录（如果不存在）
mkdir -p "$CURSOR_USER_DIR"

# 导入配置文件
if [ -f "settings.json" ]; then
    echo "📁 导入设置文件..."
    cp "settings.json" "$CURSOR_USER_DIR/"
fi

if [ -f "keybindings.json" ]; then
    echo "⌨️  导入键盘快捷键..."
    cp "keybindings.json" "$CURSOR_USER_DIR/"
fi

if [ -d "snippets" ]; then
    echo "📝 导入代码片段..."
    cp -r "snippets" "$CURSOR_USER_DIR/"
fi

echo "✅ 配置导入完成！"
echo "请重启 Cursor 以应用新配置。"
