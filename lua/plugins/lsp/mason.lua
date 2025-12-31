return {
    {
    "williamboman/mason.nvim",
    opts = {
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
            },
        },
    },
},
    {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "neovim/nvim-lspconfig",
      "hrsh7th/nvim-cmp",           -- автодополнение
      "hrsh7th/cmp-nvim-lsp",       -- источник LSP
      "hrsh7th/cmp-buffer",         -- источник по буферу
      "hrsh7th/cmp-path",           -- источник по файлам
      "L3MON4D3/LuaSnip",           -- сниппеты
      "onsails/lspkind.nvim",       -- иконки в меню
    },
    },
}
