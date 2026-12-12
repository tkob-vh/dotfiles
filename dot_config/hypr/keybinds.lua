-- 快捷键
-- https://wiki.hypr.land/configuring/core/binds/

local mainMod  = "SUPER"   -- 把 Windows 键作为主修饰键
local shiftMod = "SHIFT"

-- 常用程序
local terminal    = "kitty"
local fileManager = "yazi"
local menu        = os.getenv("HOME") .. "/.config/rofi/launchers/type-1/launcher.sh"
local browser     = "google-chrome-stable"

-- 应用
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
-- 在指定工作区直接打开终端，焦点留在当前工作区
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(terminal, { workspace = "3" }))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
-- 旧配置的 SUPER + Z 调用 ~/.local/bin/hyprland_minimize.sh，该脚本已不存在，故移除。

-- 窗口操作
hl.bind(mainMod .. " + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",     hl.dsp.window.pseudo())
hl.bind(mainMod .. " + V",     hl.dsp.layout("togglesplit"))   -- dwindle 专用
hl.bind(mainMod .. " + F",     hl.dsp.window.fullscreen())

-- 移动焦点
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- 会话：退出 / 重载配置
-- hyprshutdown 会先让应用正常退出再退出 Hyprland，比 exit() 更干净
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("hyprshutdown"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.reload_config())

-- scratchpad（特殊工作区）
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", function()
    hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" }))
end)

-- 工作区：切换用 on_current_monitor（当前显示器上的第 i 个）。
-- 移动窗口只能用绝对工作区号：0.57 的 Lua move dispatcher 不认 hyprlang 的
-- "m~N" 写法（实测传进去窗口完全不动，也不报错）。
-- 这取代了已失效的 switch_workspace.sh（其 moveworkspacetomonitor
-- 在 0.57 的 Lua dispatcher 下已不存在）。
for i = 1, 10 do
    local key = i % 10   -- 10 对应按键 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i, on_current_monitor = true }))
    -- 用函数包一层：dispatcher 在按下时才创建，目标取"当前焦点窗口"，
    -- 避免绑定对象在配置加载时就把参数固化下来。
    hl.bind(mainMod .. " + SHIFT + " .. key, function()
        hl.dispatch(hl.dsp.window.move({ workspace = i, follow = true }))
    end)
end

-- 滚轮切换工作区
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- 鼠标拖拽移动 / 缩放窗口
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- 音量 / 亮度：交给 swayosd-client，既调节又显示 OSD
-- （swayosd-server 由 autostart.lua 启动；步长沿用原来的 5%，上限 100%）
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume +5 --max-volume 100"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume -5 --max-volume 100"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true, repeating = true })

-- 亮度（背光设备是 intel_backlight）
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("swayosd-client --brightness +5 --device intel_backlight"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5 --device intel_backlight"), { locked = true, repeating = true })

-- 截图
hl.bind(mainMod .. " + PRINT",  hl.dsp.exec_cmd("hyprshot --mode window --output-folder $HOME/Pictures/Screenshots/"))
hl.bind("PRINT",                hl.dsp.exec_cmd("hyprshot --mode output --output-folder $HOME/Pictures/Screenshots/"))
hl.bind(shiftMod .. " + PRINT", hl.dsp.exec_cmd("hyprshot --mode region --output-folder $HOME/Pictures/Screenshots/"))
