vim.diagnostic.config({
  virtual_text = false,  -- отключаем "грязные" inline ошибки
  signs = true,          -- показываем значки в колонке
  underline = true,      -- подчёркивание
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
    header = "",
    prefix = "",
  },
})

-- Подсказка при наведении курсора
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focusable = false })
  end,
})

