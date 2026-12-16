vim.pack.add({
  { src = "https://github.com/nvim-mini/mini.nvim" },
})

require("mini.basics").setup({
  options = { basic = true },
  mappings = { windows = true },
  autocommands = { basic = true },
})

require("mini.starter").setup({
  footer = "",
})

require("mini.files").setup({
  windows = { preview = true },
})

require("mini.tabline").setup({
  show_icons = false,
})

require("mini.notify").setup()
vim.notify = require("mini.notify").make_notify()

require("mini.animate").setup()
require("mini.bufremove").setup()
require("mini.completion").setup()
require("mini.cursorword").setup()
require("mini.diff").setup()
require("mini.extra").setup()
require("mini.git").setup()
require("mini.hipatterns").setup()
require("mini.icons").setup()
require("mini.move").setup()
require("mini.pairs").setup()
require("mini.pick").setup()
require("mini.surround").setup()

local statusline = require("mini.statusline")

local function lsp_section()
  local seen = {}
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = vim.api.nvim_get_current_buf() })) do
    seen[client.name] = true
  end
  local names = vim.tbl_keys(seen)
  table.sort(names)
  return table.concat(names, " ")
end

local function active_statusline()
  local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
  local git = vim.b.minigit_summary and vim.b.minigit_summary.head_name or ""
  local diff = vim.b.minidiff_summary_string or ""
  local diagnostics = statusline.section_diagnostics({ trunc_width = 75, icon = "" })
  diagnostics = diagnostics:gsub("^%s+", "")
  local filename = statusline.section_filename({ trunc_width = 140 })
  local search = statusline.section_searchcount({ trunc_width = 75 })

  return statusline.combine_groups({
    { hl = mode_hl, strings = { mode } },
    { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp_section() } },
    "%<",
    { hl = "MiniStatuslineFilename", strings = { filename } },
    "%=",
    { hl = "MiniStatuslineFileinfo", strings = { vim.bo.filetype } },
    { hl = mode_hl, strings = { search, "%l|%L" } },
  })
end

local function inactive_statusline()
  return statusline.combine_groups({
    { hl = "MiniStatuslineFilename", strings = { "%f" } },
  })
end

statusline.setup({
  use_icons = false,
  content = {
    active = active_statusline,
    inactive = inactive_statusline,
  },
})
