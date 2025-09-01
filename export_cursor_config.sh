#!/bin/bash

# Cursor 配置导出脚本
# 使用方法: ./export_cursor_config.sh [导出目录]

EXPORT_DIR="${1:-./cursor_config_export}"
CURSOR_USER_DIR="$HOME/Library/Application Support/Cursor/User"

echo "🚀 开始导出 Cursor 配置..."
echo "导出目录: $EXPORT_DIR"

# 创建导出目录
mkdir -p "$EXPORT_DIR"

# 导出主要配置文件
echo "📁 导出主要配置文件..."
cp "$CURSOR_USER_DIR/settings.json" "$EXPORT_DIR/"
cp "$CURSOR_USER_DIR/keybindings.json" "$EXPORT_DIR/"

# 导出代码片段
if [ -d "$CURSOR_USER_DIR/snippets" ]; then
    echo "📝 导出代码片段..."
    cp -r "$CURSOR_USER_DIR/snippets" "$EXPORT_DIR/"
fi

# 导出扩展列表
if [ -f "$CURSOR_USER_DIR/extensions.json" ]; then
    echo "🔌 导出扩展配置..."
    cp "$CURSOR_USER_DIR/extensions.json" "$EXPORT_DIR/"
fi

# 导出工作区设置（如果存在）
if [ -f ".vscode/settings.json" ]; then
    echo "🏢 导出工作区设置..."
    mkdir -p "$EXPORT_DIR/.vscode"
    cp ".vscode/settings.json" "$EXPORT_DIR/.vscode/"
fi

# 创建导入说明文档
cat > "$EXPORT_DIR/README.md" << 'EOF'
# Cursor 配置导入说明

## 导入步骤

### 1. 复制配置文件到新设备
将以下文件复制到新设备的对应位置：

**macOS:**
- `settings.json` → `~/Library/Application Support/Cursor/User/settings.json`
- `keybindings.json` → `~/Library/Application Support/Cursor/User/keybindings.json`
- `snippets/` → `~/Library/Application Support/Cursor/User/snippets/`

**Windows:**
- `settings.json` → `%APPDATA%\Cursor\User\settings.json`
- `keybindings.json` → `%APPDATA%\Cursor\User\keybindings.json`
- `snippets/` → `%APPDATA%\Cursor\User\snippets\`

**Linux:**
- `settings.json` → `~/.config/Cursor/User/settings.json`
- `keybindings.json` → `~/.config/Cursor/User/keybindings.json`
- `snippets/` → `~/.config/Cursor/User/snippets/`

### 2. 安装扩展
如果存在 `extensions.json`，可以使用以下命令批量安装扩展：

```bash
# 在 Cursor 中按 Cmd+Shift+P (macOS) 或 Ctrl+Shift+P (Windows/Linux)
# 输入 "Extensions: Install Extensions from..." 并选择 extensions.json 文件
```

### 3. 重启 Cursor
重启 Cursor 以应用新配置。

## 注意事项
- 某些配置可能因操作系统差异而需要手动调整
- 扩展可能需要重新安装
- 工作区特定设置需要手动复制到项目目录
EOF

# 创建导入脚本
cat > "$EXPORT_DIR/import_config.sh" << 'EOF'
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
EOF

# 设置执行权限
chmod +x "$EXPORT_DIR/import_config.sh"

echo "✅ 配置导出完成！"
echo "导出目录: $EXPORT_DIR"
echo ""
echo "📋 导出内容:"
ls -la "$EXPORT_DIR"
echo ""
echo "📖 查看 README.md 了解如何在新设备上导入配置"
echo "🔄 使用 import_config.sh 脚本在新设备上自动导入配置"
