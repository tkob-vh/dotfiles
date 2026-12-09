-- =====================================================================
--  Hyprland 配置 (Lua) —— 主入口
--
--  由旧的 hyprland.conf 迁移而来。Hyprland 0.57 起 .conf 格式已被移除，
--  本文件是唯一生效的配置。
--
--  各模块按顺序加载；require 失败会被隔离在对应模块内。
--  文档: https://wiki.hypr.land/configuring/
-- =====================================================================

require("env")
require("monitors")
require("looknfeel")
require("input")
require("rules")
require("keybinds")
require("autostart")
