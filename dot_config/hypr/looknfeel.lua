-- 外观与动画
-- https://wiki.hypr.land/configuring/core/config-options/

local c = require("colors")

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {
            active_border   = { colors = { c.lavender, c.sapphire, c.flamingo }, angle = 45 },
            inactive_border = c.surface2,
        },

        -- 允许在边框和间隙上点击拖拽来缩放窗口
        resize_on_border = false,

        -- 开启前请先阅读 https://wiki.hypr.land/configuring/extra/tearing/
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        -- 焦点与非焦点窗口的透明度
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- 阴影：旧配置中为注释状态
        -- shadow = {
        --     enabled      = true,
        --     range        = 4,
        --     render_power = 3,
        --     color        = c.surface2,
        -- },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- https://wiki.hypr.land/configuring/core/animations/
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows",     enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6,  bezier = "default" })

-- 布局
hl.config({
    -- https://wiki.hypr.land/configuring/layouts/dwindle-layout/
    dwindle = {
        preserve_split = true,
        -- 注意：0.57 已移除 dwindle.pseudotile 全局开关，
        -- 伪平铺改为按窗口设置，见 rules.lua 中的 pseudo-by-default。
    },

    -- https://wiki.hypr.land/configuring/layouts/master-layout/
    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,    -- 设为 0 或 1 可关闭默认壁纸
        disable_hyprland_logo   = false, -- 设为 true 关闭随机 logo 背景
    },
})
