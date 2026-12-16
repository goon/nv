local M = {}

local instances = {}

local function open_float(buf)
  local width = math.max(20, math.floor(vim.o.columns * 0.8))
  local height = math.max(5, math.floor(vim.o.lines * 0.8))
  local row = math.max(0, math.floor((vim.o.lines - height) / 2) - 1)
  local col = math.max(0, math.floor((vim.o.columns - width) / 2))
  return vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })
end

function M.toggle(name, cmd)
  local inst = instances[name]

  if inst and inst.win and vim.api.nvim_win_is_valid(inst.win) then
    vim.api.nvim_win_hide(inst.win)
    inst.win = nil
    return
  end

  if not (inst and inst.buf and vim.api.nvim_buf_is_valid(inst.buf)) then
    local buf = vim.api.nvim_create_buf(false, true)
    vim.bo[buf].bufhidden = "hide"
    inst = { buf = buf, win = open_float(buf) }
    instances[name] = inst
    vim.fn.termopen(cmd)
    vim.api.nvim_create_autocmd("TermClose", {
      buffer = buf,
      once = true,
      callback = function()
        if vim.api.nvim_buf_is_valid(buf) then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
        if instances[name] and instances[name].buf == buf then
          instances[name] = nil
        end
      end,
    })
  else
    inst.win = open_float(inst.buf)
  end

  vim.cmd("startinsert")
end

return M
