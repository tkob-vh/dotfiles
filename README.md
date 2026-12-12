# dotfiles

用 [GNU stow](https://www.gnu.org/software/stow/) 管理的个人配置。

## 目录结构

每个顶层目录是一个 **stow 包**，包内的目录结构 = 它在目标目录里的结构。

| 包 | stow 目标 | 内容 |
|---|---|---|
| `bash/` | `~` | `.bashrc` |
| `zsh/` | `~` | `.zshrc`、`.zsh/`（alias、git 补全） |
| `vim/` | `~` | `.vimrc` |
| `dot_config/` | `~/.config` | 所有 XDG 配置 |
| `dot_local/` | `~/.local` | `bin/` 脚本、`share/fonts/` 字体、`share/fcitx5/` rime 配置 |
| `etc/` | `/etc` | `systemd/system/rclone.service`（需要 root；当前**没有**链接） |
| `assets/` | — | README 用的截图，不是 stow 包 |

`dot_config/` 里的子目录：
`hypr` `waybar` `mako` `wlogout` `swayosd` `fcitx5` `kitty` `nvim` `tmux` `yazi` `zathura` `btop` `lsd` `lazygit` `git` `rclone` `uv` `yay` `zed` `gdb` `nano` `npm` `pypoetry` `readline` `tlrc` `conda` `yarn` `starship.toml`，以及已弃用的 `dunst`。

## stow 用法

```bash
cd ~/dotfiles

# 1) 顶层包：默认目标就是包目录的父目录（~）
stow bash zsh vim

# 2) XDG 目录必须显式给 -t
stow -t ~/.config dot_config
stow -t ~/.local  dot_local

# 3) /etc 需要 root
sudo stow -t /etc etc

# 预览（-n 模拟，不落盘；-v 打印将要做的操作）
stow -n -v -t ~/.config dot_config

# 卸载某个包（只删符号链接，不动仓库里的文件）
stow -D -t ~/.config dot_config
```

要点：

- stow 在目标目录里为包内每个条目建**相对符号链接**。目标位置已有同名文件时会跳过并警告，**不会覆盖**——所以先删掉目标里原来的实体文件再 stow。
- 新增一个配置目录（比如 `dot_config/foo/`）后，重跑对应的 stow 命令即可，其它链接不受影响。
- 改配置直接改仓库里的文件（链接是活的，Hyprland/waybar/mako 等会各自热重载或下次启动生效）。
- 不想让某个文件进 git，就写进 `.gitignore`。

## 桌面环境

### Hyprland（`dot_config/hypr/`）

0.57 起 hyprlang 的 `.conf` 已被移除，配置是 Lua：`hyprland.lua` 是入口，按顺序 require 各模块。

| 文件 | 作用 |
|---|---|
| `hyprland.lua` | 入口，require 下面各模块 |
| `env.lua` | 环境变量（光标尺寸统一 24、qt6ct 主题） |
| `monitors.lua` | 显示器：eDP-1 2560×1600 @1.25、HDMI-A-1 3840×2160 |
| `looknfeel.lua` | 外观、动画、dwindle 布局 |
| `input.lua` | 输入、触控板手势（3 指移焦点 / 4 指切工作区）、xwayland |
| `keybinds.lua` | 快捷键（见下） |
| `rules.lua` | 窗口规则 + 图层规则（waybar / wlogout / mako 的模糊） |
| `autostart.lua` | 自启动（见下） |
| `colors.lua` | Catppuccin Mocha 调色板 |
| `hypridle.conf` | 空闲：5 分钟锁屏 / 10 分钟熄屏 / 30 分钟挂起 |
| `hyprlock.conf` | 锁屏界面 |
| `hyprpaper.conf` | 壁纸 |
| `hyprlauncher.conf` | 启动器配置（hyprlang） |
| `hyprtoolkit.conf` | hyprtoolkit 配色（hyprlauncher 用，Catppuccin Mocha） |
| `Scripts/songdetail.sh` | 锁屏上显示当前播放的歌曲 |

**自启动**（`autostart.lua`）：polkit 代理 → hyprpaper → waybar → fcitx5 → hyprlauncher 守护进程 → mako → swayosd-server → hypridle → GTK 深色模式 → cliphist 剪贴板监听。

**快捷键**（`keybinds.lua`）：

| 按键 | 动作 |
|---|---|
| `SUPER + T` / `SUPER + SHIFT + T` | 打开 kitty / 打开 kitty 到工作区 3 |
| `SUPER + B` / `SUPER + Y` | Chrome / yazi |
| `SUPER + R` | hyprlauncher 启动器（`hyprlauncher -t` 切换） |
| `SUPER + Q` / `SUPER + E` | 关闭窗口 / 锁屏（hyprlock） |
| `SUPER + F` / `SUPER + space` | 全屏 / 切换浮动 |
| `SUPER + P` / `SUPER + V` | 伪平铺 / dwindle 切换分割方向 |
| `SUPER + H/J/K/L` | 焦点左/下/上/右 |
| `SUPER + 1…0` | 切到第 1–10 个工作区（当前显示器） |
| `SUPER + SHIFT + 1…0` | 把窗口移到第 1–10 个工作区 |
| `SUPER + S` / `SUPER + SHIFT + S` | 显示隐藏 scratchpad / 把窗口送进 scratchpad |
| `SUPER + SHIFT + E` / `SUPER + SHIFT + R` | 退出会话（hyprshutdown）/ 重载配置 |
| `SUPER + 滚轮` | 切换工作区 |
| `SUPER + 左键/右键拖拽` | 移动 / 缩放窗口 |
| 音量、亮度键 | `swayosd-client`（调节 + 显示 OSD） |
| `PRINT` / `SUPER+PRINT` / `SHIFT+PRINT` | 全屏 / 当前窗口 / 区域截图（hyprshot） |

**几个坑**（都写在对应文件的注释里）：

- `SUPER+SHIFT+数字` 用的是**绝对工作区号**：Lua 的 `move` 没有 `on_current_monitor`，单屏下等价，多屏下不是"当前屏的第 N 个"。
- `hypridle.service` 保持 disabled，由 autostart 启动，避免两个实例。
- dunst 已 `systemctl --user mask`（D-Bus 静态单元，不 mask 会抢回通知总线），由 mako 接管。回退：`systemctl --user unmask dunst.service`。

### 顶栏 waybar（`dot_config/waybar/`）

| 文件 | 作用 |
|---|---|
| `config` | 模块布局与各模块配置 |
| `style.css` | 样式（半透明胶囊，模糊靠 Hyprland 的 layer rule） |
| `mocha.css` | Catppuccin Mocha 调色板 |
| `scripts/im.sh` | 输入法指示（读 `fcitx5-remote -n`，输出 中/英） |
| `scripts/focus-window.sh` | 点击工作区里的应用图标时聚焦该窗口 |

模块布局：

- 左：`custom/arch`（点击弹 wlogout 电源菜单）、`hyprland/workspaces`（1–10 常驻，数字后面跟该工作区里的应用字形）
- 中：`hyprland/window`（当前窗口标题；空工作区时自动隐藏）
- 右：`tray`、`custom/im`、`privacy`、`network`、`cpu`、`pulseaudio`、`battery`、`idle_inhibitor`、`clock`

踩过的坑：

- 电池 / 亮度图标必须用**当前 Nerd Font 的 nf-md 码位**（电池 U+F0079 起、亮度 U+F00DA 起）；旧的 U+E3xx / U+F5xx 码位在新版字体里是别的字形。
- `hyprland/window` 的 `empty` 类挂在**整条栏的窗口**上（0.16 覆盖了 `setClass`），所以选择器要写 `.empty #window`，不是 `#window.empty`。
- `idle-inhibitor` 在 0.16 里是**下划线**写法，写成连字符会报 Unknown module。
- 数值模块用 `min-width: 3.7em` 固定宽度（等宽字体下"图标 + 空格 + 100%"= 6 字符 = 3.6em），避免位数变化时胶囊跳动。
- Hyprland 没实现 `zwlr_foreign_toplevel_manager_v1`，所以 `wlr/taskbar` 和 workspaces 的图标式 taskbar 都拿不到窗口图标；每个工作区显示应用用的是 `window-rewrite`（走 IPC）。

### 通知 mako（`dot_config/mako/config`）

Wayland 原生通知守护进程，layer-shell，所以能吃到 Hyprland 的模糊。

- 图标：`icons=1`、`max-icon-size=48`、`icon-location=left`
- 外观：`#1e1e2eD9` 底、`#cdd6f4` 字、2px 边框、16px 圆角、进度条 sky；右上角、overlay 层
- 交互：左键触发默认动作、中键全部关闭、右键关闭当前
- 紧急程度：low 灰、normal 蓝、critical 红且不自动消失
- 格式：应用名（小号灰字）+ 加粗标题 + 正文
- 历史：`history=1` + `max-history=50`

常用：`makoctl dismiss --all`、`makoctl list`、`makoctl restore`。

### 电源菜单 wlogout（`dot_config/wlogout/`）

`layout` 定义 6 个按钮（Lock / Logout / Suspend / Hibernate / Reboot / Shutdown，各带快捷键），`style.css` 是 Catppuccin 风格（半透明 + 模糊、圆角 24px、描边式悬停）。

触发方式：点顶栏的 Arch logo → `wlogout -b 3 -m 140 -c 24 -r 24`。

### 音量 / 亮度 OSD（`dot_config/swayosd/style.css`）

swayosd 的默认样式只给 progress 设了 `min-height`，GTK 会把宽度算成 -2 导致 OSD 完全看不见；这里的自定义样式给 `progressbar` / `trough` 补了 `min-width: 320px`。

键位在 `hypr/keybinds.lua`，服务由 `autostart.lua` 用 `--style` 启动（swayosd 不展开 `~`，所以路径是写死的）。

### 输入法 fcitx5（`dot_config/fcitx5/`）

`profile` 默认输入法是 rime，`conf/` 里是各 addon 的配置。rime 的自定义配置在 `dot_local/share/fcitx5/rime/`。

顶栏的输入法指示走 `scripts/im.sh`；托盘里 fcitx5 自己的图标被 waybar 的 `tray.icons` 藏掉了，避免出现两个指示。

## 终端 / 编辑器 / 工具

### kitty
- 字体 FiraCode Nerd Font，主题 [Catppuccin](https://github.com/catppuccin/kitty)，启动时自动进 tmux。

### Starship
终端提示符，见 `dot_config/starship.toml`。

![starship](assets/starship.png)

### zsh
插件：zsh-autosuggestions、zsh-syntax-highlighting；`~/.zsh/` 里是 alias 和 git 补全。

### neovim
主题 [Catppuccin](https://github.com/catppuccin/nvim)。常用 keymap：

```lua
-- 窗口导航
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- 调整窗口大小
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)

-- readline 行为（insert 模式）
vim.keymap.set('i', '<C-a>', '<C-o>^')
vim.keymap.set('i', '<C-e>', '<C-o>$')
vim.keymap.set('i', '<C-k>', '<C-o>C')

-- LSP
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)
vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format { async = true } end)
```

完整 keymap 用 `:map` 查看。插件：nvim-lspconfig、mason.nvim、lualine、markdown-preview、nvim-treesitter、nvim-autopairs、Comment.nvim、nvim-notify、leetcode.nvim 等。

### tmux
主题 Catppuccin。`C^h/j/k/l` 在面板间移动，`C^b + C^g` 调 navi。插件：tpm、tmux-sensible、tmux-battery。

### yazi
终端文件管理器，配置在 `dot_config/yazi/`。

### 其它
- `lsd` 替代 `ls`，`bat` 替代 `cat`，`btop` 替代 `top`
- `zathura` + foliate 看 PDF / EPUB
- `dot_local/share/fonts/` 放 SF Pro Display（stow 到 `~/.local/share/fonts/`）
