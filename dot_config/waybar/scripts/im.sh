#!/usr/bin/env bash
# 当前 fcitx5 输入法，供 waybar 的 custom/im 模块显示
im=$(fcitx5-remote -n 2>/dev/null)
case "$im" in
    rime|*pinyin*|*chinese*|zh*) printf '中' ;;
    *) printf '英' ;;
esac
