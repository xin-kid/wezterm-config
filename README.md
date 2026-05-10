# WezTerm · Cobalt2 配置使用手册

> 本配置从 **Tabby** 迁移而来。Tabby 在使用 AI 相关 TUI 工具（如 aichat、mods 等）时，中文输入法会导致输入框光标异常偏移（Electron 渲染问题）。WezTerm 基于原生 GPU 渲染，彻底解决该问题，同时保留了 Tabby 的操作习惯。

---

## 环境要求

| 依赖 | 说明 |
|------|------|
| **WSL2 + Ubuntu** | 高度依赖，默认启动进入 WSL Ubuntu `~` 目录 |
| **JetBrainsMono Nerd Font** | Tab 图标 / 分隔符渲染所需，[下载地址](https://www.nerdfonts.com/font-downloads) |
| **WezTerm** | 建议使用最新稳定版，[下载地址](https://wezfurlong.org/wezterm/installation.html) |

---

## 安装步骤

### 1. 安装 WezTerm

前往 [wezfurlong.org/wezterm](https://wezfurlong.org/wezterm/installation.html) 下载并安装适合你系统的版本。

### 2. 安装 JetBrainsMono Nerd Font

前往 [nerdfonts.com](https://www.nerdfonts.com/font-downloads) 下载 **JetBrainsMono Nerd Font**，解压后全选字体文件右键 → 为所有用户安装。

### 3. 克隆配置文件

```powershell
git clone https://github.com/xin-kid/wezterm-config.git "$env:USERPROFILE\.config\wezterm"
```

> 如果目录已存在，请先备份原有配置。

### 4. 确认 WSL2 已安装

```powershell
# 查看已安装的发行版
wsl -l -v
```

若未安装，执行：

```powershell
wsl --install -d Ubuntu
```

安装完成后重启系统，进入 Ubuntu 完成初始化设置。

若你的发行版名称不是 `Ubuntu`，修改 `wezterm.lua` 中的以下配置：

```lua
config.default_prog = { "wsl.exe", "-d", "你的发行版名称", "--cd", "~" }
```

### 5. 配置 Tab 动态标题（可选）

在 WSL 内的 `~/.zshrc` 末尾添加以下内容，让 Tab 实时显示当前运行的命令：

```zsh
# 执行命令前显示命令名
function preexec() {
  echo -ne "\033]0;$(echo "$1" | cut -d' ' -f1 | xargs basename)\007"
}
# 命令结束后显示当前目录
function precmd() {
  echo -ne "\033]0;zsh: ${PWD/#$HOME/~}\007"
}
```

然后执行：

```zsh
source ~/.zshrc
```

> 使用 Oh My Zsh 时，将以上代码放在 `source $ZSH/oh-my-zsh.sh` **之后**。

### 6. 添加右键菜单（可选）

双击配置目录下的 `add-context-menu.reg` 导入注册表，即可在文件夹右键菜单中出现「Open WezTerm Here」。

> 默认 WezTerm 安装路径为 `D:\Application\WezTerm\`，如不同请先用文本编辑器修改 `.reg` 文件中的路径再导入。

移除右键菜单：双击 `remove-context-menu.reg`。

### 7. 启动 WezTerm

启动后将自动进入 WSL Ubuntu 的 Home 目录，配置即刻生效。

---

### 编辑

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + C` | 发送中断信号（透传给 Shell） |
| `Ctrl + Shift + C` | 复制选中内容到剪贴板 |
| `Ctrl + Shift + V` | 从剪贴板粘贴 |
| `Shift + Insert` | 从剪贴板粘贴（备用） |
| `Ctrl + Shift + A` | 选中当前行 |
| `Ctrl + Shift + F` | 搜索（区分大小写） |
| `Ctrl + Shift + Backspace` | 清空当前行输入（发送 `Ctrl+U`） |

### 光标移动（透传给 Shell）

| 快捷键 | 功能 |
|--------|------|
| `Home` | 移动到行首 |
| `End` | 移动到行尾 |
| `Ctrl + ←` | 向左跳一个单词 |
| `Ctrl + →` | 向右跳一个单词 |
| `Ctrl + Backspace` | 向左删除一个单词 |
| `Ctrl + Delete` | 向右删除一个单词 |

### 字体缩放

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + =` | 放大字体 |
| `Ctrl + -` | 缩小字体 |
| `Ctrl + 0` | 重置字体大小 |

### 滚动

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + PageUp` | 滚动到顶部 |
| `Ctrl + Shift + End` | 滚动到底部 |
| `Alt + PageUp` | 向上翻页 |
| `Alt + PageDown` | 向下翻页 |

### 窗口

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + Shift + N` | 新建窗口 |
| `F11` | 切换全屏 |
| `Alt + Enter` | 切换全屏 |
| `Ctrl + ,` | 打开 Debug Overlay（配置调试） |

### Tab 管理

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + Shift + T` | 新建 Tab（WSL） |
| `Ctrl + Shift + B` | 新建 Tab（PowerShell） |
| `Ctrl + Shift + W` | 关闭当前 Tab（无需确认） |
| `Ctrl + Shift + R` | 手动重命名当前 Tab |
| `Ctrl + Tab` | 切换到下一个 Tab |
| `Ctrl + Shift + Tab` | 切换到上一个 Tab |
| `Ctrl + Shift + →` | 切换到下一个 Tab |
| `Ctrl + Shift + ←` | 切换到上一个 Tab |
| `Ctrl + Shift + PageUp` | 将当前 Tab 向左移动 |
| `Ctrl + Shift + PageDown` | 将当前 Tab 向右移动 |
| `Alt + 1~0` | 直接跳转到第 1～10 个 Tab |

### 分屏（Pane）

| 快捷键 | 功能 |
|--------|------|
| `Ctrl + Shift + S` | 左右分屏 |
| `Ctrl + Shift + D` | 上下分屏 |
| `Ctrl + Alt + →` | 切换到右侧 Pane |
| `Ctrl + Alt + ←` | 切换到左侧 Pane |
| `Ctrl + Alt + ↑` | 切换到上方 Pane |
| `Ctrl + Alt + ↓` | 切换到下方 Pane |
| `Ctrl + Alt + [` | 切换到上一个 Pane |
| `Ctrl + Alt + ]` | 切换到下一个 Pane |
| `Ctrl + Alt + Enter` | 最大化 / 还原当前 Pane |

### 鼠标

| 操作 | 功能 |
|------|------|
| `Ctrl + 左键单击` | 打开链接 |
| `右键单击` | 从剪贴板粘贴 |

---

## 右键菜单集成（可选）

配置目录下提供了注册表文件，可在文件夹右键菜单中添加「Open WezTerm Here」：

```
add-context-menu.reg     # 添加右键菜单
remove-context-menu.reg  # 移除右键菜单
```

> 双击 `.reg` 文件导入即可。默认 WezTerm 路径为 `D:\Application\WezTerm\`，如安装路径不同请先编辑文件中的路径。
