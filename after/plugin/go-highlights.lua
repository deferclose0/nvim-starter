-- Расширенная подсветка для Go в стиле One Dark
-- Этот файл загружается после темы и Treesitter

-- Цвета из One Dark
local colors = {
  blue     = "#61afef",
  cyan     = "#56b6c2",
  green    = "#98c379",
  orange   = "#d19a66",
  purple   = "#c678dd",
  red      = "#e06c75",
  yellow   = "#e5c07b",
  comment  = "#959ba6",
  fg       = "#ccd2de",
}

-- Вспомогательная функция
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Комментарии, импорты, ключевые слова
hl("@comment",       { fg = colors.comment, italic = true })
hl("@keyword",       { fg = colors.purple, bold = true })
hl("@include",       { fg = colors.orange, bold = true })      -- import
hl("@keyword.return",{ fg = colors.purple, bold = true })

-- Идентификаторы и функции
hl("@function",      { fg = colors.blue, bold = true })
hl("@function.call", { fg = colors.blue })
hl("@method",        { fg = colors.cyan })
hl("@parameter",     { fg = colors.orange })
hl("@variable",      { fg = colors.fg })
hl("@variable.builtin", { fg = colors.red, italic = true })     -- например, `nil`, `true`, `false`

-- Типы и структуры
hl("@type",          { fg = colors.yellow })
hl("@type.builtin",  { fg = colors.yellow, italic = true })
hl("@field",         { fg = colors.cyan })
hl("@property",      { fg = colors.cyan })

-- Строки, числа, константы
hl("@string",        { fg = colors.green })
hl("@number",        { fg = colors.orange })
hl("@constant",      { fg = colors.cyan })
hl("@constant.builtin", { fg = colors.cyan, italic = true })

-- Специфичные для Go
hl("@keyword.package", { fg = colors.purple, bold = true })
hl("@keyword.import",  { fg = colors.orange, bold = true })
hl("@function.builtin", { fg = colors.blue, italic = true })    -- например, make(), len(), append()

