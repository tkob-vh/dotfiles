-- 环境变量
-- https://wiki.hypr.land/configuring/core/environment-variables/

-- 光标尺寸：XCURSOR_SIZE 作用于 Xwayland 应用，HYPRCURSOR_SIZE 作用于原生
-- Wayland 应用，两者不一致时两类应用的光标大小会不同。
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- 缩放：屏幕是 scale 1.25，交给 Hyprland 的分数缩放处理即可。
-- 旧配置里的 QT_AUTO_SCREEN_SCALE_FACTOR / QT_DEVICE_PIXEL_RATIO 是 Qt5 时代的
-- 强制缩放变量（Qt6 已忽略前者，改用 QT_ENABLE_HIGHDPI_SCALING），会让残留的
-- Qt5 应用按 2x 渲染、在 1.25 的屏上偏大，故移除。
-- 旧配置里 GDK_SCALE / GDK_DPI_SCALE 写成了 env = GDK_SCALE=2（等号而非逗号），
-- hyprlang 解析后并未生效，这里保持不启用。

-- Qt 主题：交给 qt6ct（已安装）。Qt5 应用另需 qt5ct。
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
