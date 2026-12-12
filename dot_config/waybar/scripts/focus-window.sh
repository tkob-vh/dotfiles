#!/usr/bin/env bash
# 由 hyprland/workspaces 的 on-click-window 调用：点击工作区里的应用图标时聚焦该窗口
hyprctl eval "hl.dispatch(hl.dsp.focus({ window = \"address:$1\" }))" >/dev/null 2>&1
