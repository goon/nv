vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

require("lsp.lua_ls")
require("lsp.nixd")
require("lsp.rust_analyzer")

vim.lsp.enable({
  "bashls",
  "basedpyright",
  "lua_ls",
  "marksman",
  "nixd",
  "ruff",
  "rust_analyzer",
  "vtsls",
})
