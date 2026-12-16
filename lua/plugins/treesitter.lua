vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

require("nvim-treesitter").setup()

require("nvim-treesitter").install({
  "bash",
  "css",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "nix",
  "python",
  "rust",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "bash",
    "css",
    "javascript",
    "javascriptreact",
    "json",
    "lua",
    "markdown",
    "nix",
    "python",
    "rust",
    "sh",
    "typescript",
    "typescriptreact",
    "vim",
  },
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
