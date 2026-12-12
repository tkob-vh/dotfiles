-- 自启动
-- https://wiki.hypr.land/configuring/core/autostart/

hl.on("hyprland.start", function()
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("hyprpaper")   -- 壁纸，配置见 hyprpaper.conf
    hl.exec_cmd("waybar")
    hl.exec_cmd("fcitx5")
    hl.exec_cmd("hyprlauncher -d")   -- 启动器守护进程，SUPER+R 用 hyprlauncher -t 切换
    hl.exec_cmd("mako")              -- 通知守护进程（dunst 已 mask）
    hl.exec_cmd("swayosd-server --style /home/charswool/.config/swayosd/style.css")   -- 音量/亮度 OSD，键位见 keybinds.lua
    hl.exec_cmd("hypridle")    -- 空闲锁屏/熄屏/挂起，配置见 hypridle.conf
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")

    -- 剪贴板历史（cliphist）
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- 注意：hypridle.service 保持 disabled，由这里启动，避免出现两个实例。
