-- 窗口规则
-- https://wiki.hypr.land/configuring/core/rules/window-rules/

-- 忽略所有应用的最大化请求
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- 替代已移除的 dwindle.pseudotile = true：新窗口默认伪平铺，
-- 仍可用 SUPER + P 逐个切换。
--
-- 已停用：伪平铺会让窗口保持客户端自己请求的大小（kitty 默认只有
-- 640x400），在 2560x1600 / scale 1.25 的屏幕上显得非常小。
-- 需要时对单个窗口按 SUPER + P 切换即可。
-- hl.window_rule({
--     name  = "pseudo-by-default",
--     match = { class = ".*" },
--
--     pseudo = true,
-- })

-- 图层规则
-- https://wiki.hypr.land/configuring/core/rules/layer-rules/
--
-- 全局 blur 已开启，但所有窗口 opacity 都是 1.0，没有半透明表面时模糊不会产生
-- 可见效果；给 waybar / rofi 这类图层开模糊才看得到。
hl.layer_rule({
    name  = "blur-waybar",
    match = { namespace = "^waybar$" },

    blur = true,
})

hl.layer_rule({
    name  = "blur-rofi",
    match = { namespace = "^rofi$" },

    blur = true,
})
