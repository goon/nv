local theme_path = vim.fn.expand("$HOME/.cache/ruhe/themes/nvim.lua")

local function apply_theme()
  pcall(dofile, theme_path)
end

local signal = vim.uv.new_signal()
if signal then
  vim.uv.signal_start(signal, "sigusr1", function()
    vim.schedule(function()
      apply_theme()
      print("Theme Reloaded")
    end)
  end)
end

apply_theme()

return signal
