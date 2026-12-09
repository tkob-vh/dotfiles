-- 显示器配置
-- https://wiki.hypr.land/configuring/core/monitors/

-- 内屏：2560x1600，scale 1.25 → 逻辑宽度 2048
hl.monitor({
    output   = "eDP-1",
    mode     = "2560x1600@60",
    position = "0x0",
    scale    = 1.25,
})

-- 外接 4K 屏：从旧 monitors.conf（nwg-displays 生成）迁移而来。
-- 位置 2048x0 紧贴内屏逻辑宽度右侧；未连接时这条规则会被自动忽略。
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "3840x2160@60",
    position = "2048x0",
    scale    = 1.0,
})
