-- 输入设备
-- https://wiki.hypr.land/configuring/core/config-options/#input

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 ~ 1.0，0 表示不修改

        touchpad = {
            natural_scroll = false,
            scroll_factor  = 0.6, -- 触控板滚动倍率，1.0 为默认，小于 1 变慢
        },
    },

    gestures = {
        workspace_swipe_invert = false,
    },

    -- https://wiki.hypr.land/configuring/extra/xwayland/
    xwayland = {
        force_zero_scaling = true,
    },
})

-- 旧配置中的 epic-mouse-v1 当前并未连接（现有鼠标为 06cbcd3e:00-06cb:ce78-mouse）。
-- 保留此项，插上该设备时自动生效。
-- https://wiki.hypr.land/configuring/core/devices/
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- 触控板手势
-- https://wiki.hypr.land/configuring/advanced-and-cool/gestures/
--
-- 三指左右滑：在当前工作区的窗口之间移动焦点（不翻页）。
-- 手势的 lua action 里不能直接调 hl.dsp.*，必须用 hl.dispatch() 包一层才会执行。
hl.gesture({
    fingers   = 3,
    direction = "left",
    action    = function()
        hl.dispatch(hl.dsp.focus({ direction = "left" }))
    end,
})

hl.gesture({
    fingers   = 3,
    direction = "right",
    action    = function()
        hl.dispatch(hl.dsp.focus({ direction = "right" }))
    end,
})

-- 四指左右滑：切换工作区。
hl.gesture({
    fingers   = 4,
    direction = "horizontal",
    action    = "workspace",
})
