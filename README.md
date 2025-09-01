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
