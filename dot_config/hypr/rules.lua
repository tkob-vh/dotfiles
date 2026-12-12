-- 窗口规则
-- https://wiki.hypr.land/configuring/core/rules/window-rules/
--
-- 写规则的几条原则：
--   1. match 用锚定正则（^...$），避免误伤同类应用
--   2. 每条规则都给 name，以后好定位、好停用
--   3. 这些是"静态效果"，只在窗口打开时生效一次；匹配 class / title 时实际比的是
--      initialClass / initialTitle —— 应用启动后改类名的，要改用 initial_class
--   4. size / move 只对浮动窗口有效，且必须写成两个元素的表或用空格分隔的字符串
--      （"{ 420, 640 }" 或 "420 640"；写成 "420x640" / "420,640" 是配置错误）
--   5. 查某个窗口的 class / title：hyprctl activewindow | grep -E 'class|title'
--      或者开着那个窗口时 hyprctl clients | grep -E 'class|title'

-- ① 忽略所有应用的最大化请求
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- ② 对话框 / 文件选择器：浮动 + 居中
--    覆盖不全是常态：遇到新的对话框类应用，把它的 class 加进正则即可。
hl.window_rule({
    name   = "float-dialogs",
    match  = { class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal-kde|zenity|kdialog)$" },

    float  = true,
    center = true,
})

-- ③ 画中画：浮动 + 钉在所有工作区上
--    pin 只对浮动窗口生效，所以必须和 float 一起写
hl.window_rule({
    name  = "pip",
    match = { title = "^(Picture-in-Picture)$" },

    float = true,
    pin   = true,
})

-- ④ 固定工作区（收益最大的一条，但要先决定你的工作区布局，故默认注释）
--    取消注释并改成你的布局；silent = 窗口开过去，但你的视线不跟着切。
-- hl.window_rule({
--     name      = "browser-on-ws2",
--     match     = { class = "^google-chrome$" },
--     workspace = "2 silent",
-- })
-- hl.window_rule({
--     name      = "obsidian-on-ws4",
--     match     = { class = "^md.obsidian.Obsidian$" },
--     workspace = "4 silent",
-- })

-- ⑤ 小窗口固定尺寸（聊天 / 音乐 / 便签这类）
-- hl.window_rule({
--     name   = "small-float",
--     match  = { class = "^(org.telegram.desktop)$" },
--
--     float  = true,
--     size   = { 420, 640 },
--     center = true,
-- })

-- ⑥ 老式 X11 应用整体浮动（谨慎：会把所有 Xwayland 窗口都变成浮动）
-- hl.window_rule({
--     name  = "float-xwayland",
--     match = { xwayland = true },
--
--     float = true,
-- })

-- 图层规则
-- https://wiki.hypr.land/configuring/core/rules/layer-rules/
--
-- 全局 blur 已开启，但所有窗口 opacity 都是 1.0，没有半透明表面时模糊不会产生
-- 可见效果；给 waybar / wlogout / mako 这类图层开模糊才看得到。
hl.layer_rule({
    name  = "blur-waybar",
    match = { namespace = "^waybar$" },

    blur = true,
})

hl.layer_rule({
    name  = "blur-wlogout",
    match = { namespace = "^logout_dialog$" },

    blur = true,
})

-- mako 的图层命名空间是 notifications（不是 mako）
hl.layer_rule({
    name  = "blur-mako",
    match = { namespace = "^notifications$" },

    blur = true,
})
