-- blink.cmp：只覆盖按键预设，其余沿用 LazyVim 默认
-- 不再锁 v0.*（LazyVim 16 搭配 blink v1）
return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = { preset = "default" },
      appearance = { nerd_font_variant = "mono" },
    },
  },
}
