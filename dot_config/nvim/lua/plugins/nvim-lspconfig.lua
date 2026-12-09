-- LSP 配置（LazyVim 16 使用原生 vim.lsp.config）
-- Rust / TypeScript 已改用 LazyVim extras：rustaceanvim + vtsls（见 lazyvim.json）
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        keys = {
          { "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
        },
        -- 新版 root_dir 签名为 (bufnr, on_dir)，必须调用 on_dir 才会启动 LSP
        root_dir = function(bufnr, on_dir)
          local root = vim.fs.root(bufnr, {
            "Makefile",
            "configure.ac",
            "configure.in",
            "config.h.in",
            "meson.build",
            "meson_options.txt",
            "build.ninja",
          })
            or vim.fs.root(bufnr, { "compile_commands.json", "compile_flags.txt" })
            or vim.fs.root(bufnr, { ".git" })
          on_dir(root)
        end,
        -- 原先写在 capabilities 里的 offsetEncoding 不是合法字段，正确的是 offset_encoding
        offset_encoding = "utf-16",
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          "--function-arg-placeholders",
          "--fallback-style=llvm",
        },
        init_options = {
          usePlaceholders = true,
          completeUnimported = true,
          clangdFileStatus = true,
          fallbackFlags = { "--std=c++23" },
        },
      },
    },
  },
}
